<template>
    <div class="app-container">
        <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
            <el-form-item label="院校名称" prop="name">
                <el-input
                        v-model="queryParams.name"
                        placeholder="请输入院校名称"
                        clearable
                        @keyup.enter="handleQuery"
                />
            </el-form-item>
            <el-form-item label="院校类型" prop="professionalType">
                <el-input
                        v-model="queryParams.professionalType"
                        placeholder="请输入院校类型"
                        clearable
                        @keyup.enter="handleQuery"
                />
            </el-form-item>
            <el-form-item label="办学类型" prop="universityType">
                <el-input
                        v-model="queryParams.universityType"
                        placeholder="公办/民办"
                        clearable
                        @keyup.enter="handleQuery"
                />
            </el-form-item>
            <el-form-item>
                <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
                <el-button icon="Refresh" @click="resetQuery">重置</el-button>
            </el-form-item>
        </el-form>

        <el-row :gutter="10" class="mb8">
            <el-col :span="1.5">
                <el-button
                        type="primary"
                        plain
                        icon="Plus"
                        @click="handleAdd"
                        v-hasPermi="['system:university:add']"
                >新增</el-button>
            </el-col>
            <el-col :span="1.5">
                <el-button
                        type="success"
                        plain
                        icon="Edit"
                        :disabled="single"
                        @click="handleUpdate"
                        v-hasPermi="['system:university:edit']"
                >修改</el-button>
            </el-col>
            <el-col :span="1.5">
                <el-button
                        type="danger"
                        plain
                        icon="Delete"
                        :disabled="multiple"
                        @click="handleDelete"
                        v-hasPermi="['system:university:remove']"
                >删除</el-button>
            </el-col>
            <el-col :span="1.5">
                <el-button
                        type="warning"
                        plain
                        icon="Download"
                        @click="handleExport"
                        v-hasPermi="['system:university:export']"
                >导出</el-button>
            </el-col>
            <el-col :span="1.5">
                <el-button
                    type="success"
                    icon="el-icon-upload"
                    size="mini"
                    @click="universityOpen = true"
                >批量导入院校信息</el-button>
            </el-col>
            <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
        </el-row>

        <el-table v-loading="loading" :data="universityList" @selection-change="handleSelectionChange">
            <el-table-column type="selection" width="55" align="center" />
            <el-table-column label="院校ID" align="center" prop="id" />
            <el-table-column label="院校名称" align="center" prop="name" />
            <el-table-column label="院校类型" align="center" prop="professionalType" />
            <el-table-column label="办学类型" align="center" prop="universityType" />
            <el-table-column label="省份" align="center" prop="province" />
            <el-table-column label="详细地址" align="center" prop="address" />
            <el-table-column label="主管部门" align="center" prop="department" />
            <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
                <template #default="scope">
                    <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['system:university:edit']">修改</el-button>
                    <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['system:university:remove']">删除</el-button>
                </template>
            </el-table-column>
        </el-table>

        <pagination
                v-show="total>0"
                :total="total"
                v-model:page="queryParams.pageNum"
                v-model:limit="queryParams.pageSize"
                @pagination="getList"
        />

        <!-- 添加或修改院校信息对话框 -->
        <el-dialog :title="title" v-model="open" width="500px" append-to-body>
            <el-form ref="universityRef" :model="form" :rules="rules" label-width="80px">
                <el-form-item label="院校名称" prop="name">
                    <el-input v-model="form.name" placeholder="请输入院校名称" />
                </el-form-item>
                <el-form-item label="院校类型" prop="professionalType">
                    <el-input v-model="form.professionalType" placeholder="综合/理工/财经等" />
                </el-form-item>
                <el-form-item label="办学类型" prop="universityType">
                    <el-input v-model="form.universityType" placeholder="公办/民办" />
                </el-form-item>
                <el-form-item label="办学层次" prop="eucationalLevel">
                    <el-input v-model="form.eucationalLevel" placeholder="本科/专科" />
                </el-form-item>
                <el-form-item label="详细地址" prop="address">
                    <el-input v-model="form.address" placeholder="请输入详细地址" />
                </el-form-item>
                <el-form-item label="主管部门" prop="department">
                    <el-input v-model="form.department" placeholder="请输入主管部门" />
                </el-form-item>
            </el-form>
            <template #footer>
                <div class="dialog-footer">
                    <el-button type="primary" @click="submitForm">确 定</el-button>
                    <el-button @click="cancel">取 消</el-button>
                </div>
            </template>
        </el-dialog>

        <!-- 添加或修改批量上传院校信息对话框 -->
        <el-dialog :title="universityTitle" v-model="universityOpen" width="500px" center append-to-body>
            <el-form ref="form" :model="form" :rules="rules" label-width="80px">
                <!--action 后台的接口地址 -->
                <!--headers 后端的接口需要的请求头 -->
                <el-upload
                    style="text-align: center"
                    drag
                    ref="uploadRef"
                    :limit="1"
                    accept=".xlsx"
                    :action="upload.url"
                    :headers="upload.headers"
                    :file-list="upload.fileList"
                    :on-progress="handleFileUploadProgress"
                    :on-success="handleFileSuccess"
                    :auto-upload="false"
                >
                    <el-icon class="el-icon--upload"><upload-filled /></el-icon>
                    <div class="el-upload__text">拖拽文件到此处或 <em>点击上传</em></div>
                    <div class="el-upload__tip" slot="tip">仅限xlsx文件</div>
                </el-upload>
            </el-form>
            <template #footer>
                <div class="dialog-footer">
                    <el-button type="primary" :loading="upload.isUploading" @click="submitUpload">确 定</el-button>
                    <el-button @click="universityOpen = false">取 消</el-button>
                </div>
            </template>
        </el-dialog>

    </div>
</template>

<script setup name="University">
import { listUniversity, getUniversity, delUniversity, addUniversity, updateUniversity } from "@/api/system/university"
import { getToken } from "@/utils/auth";
import { UploadFilled } from '@element-plus/icons-vue'

const { proxy } = getCurrentInstance()

const universityList = ref([])
const open = ref(false)
const loading = ref(true)
const showSearch = ref(true)
const ids = ref([])
const single = ref(true)
const multiple = ref(true)
const total = ref(0)
const title = ref("")
const universityTitle = ref("")
const universityOpen = ref(false)
const uploadRef = ref({})
// 上传参数
const upload = ref({
    // 是否禁用上传
    isUploading: false,
    // 设置上传的请求头部
    headers: { Authorization: "Bearer " + getToken() },
    // 上传的地址
    url: import.meta.env.VITE_APP_BASE_API + "/system/university/excelUpload",
    // 上传的文件列表
    fileList: []
})

const data = reactive({
    form: {},
    queryParams: {
        pageNum: 1,
        pageSize: 10,
        name: null,
        professionalType: null,
        universityType: null,
        department: null,
        address: null
    },
    rules: {
        name: [
            { required: true, message: "院校名称不能为空", trigger: "blur" }
        ],
        universityType: [
            { required: true, message: "办学类型不能为空", trigger: "blur" }
        ],
    }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询院校信息列表 */
function getList() {
    loading.value = true
    listUniversity(queryParams.value).then(response => {
        universityList.value = response.rows
        total.value = response.total
        loading.value = false
    })
}

// 取消按钮
function cancel() {
    open.value = false
    reset()
}

// 表单重置
function reset() {
    form.value = {
        id: null,
        name: null,
        professionalType: null,
        universityType: null,
        eucationalLevel: null,
        department: null,
        address: null,
        phone: null,
        email: null,
        webAddress: null,
        leader: null
    }
    proxy.resetForm("universityRef")
}

/** 搜索按钮操作 */
function handleQuery() {
    queryParams.value.pageNum = 1
    getList()
}

/** 重置按钮操作 */
function resetQuery() {
    proxy.resetForm("queryRef")
    handleQuery()
}

// 多选框选中数据
function handleSelectionChange(selection) {
    ids.value = selection.map(item => item.id)
    single.value = selection.length !== 1
    multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
    reset()
    open.value = true
    title.value = "添加院校信息"
}

/** 修改按钮操作 */
function handleUpdate(row) {
    reset()
    const _universityId = row.id || ids.value
    getUniversity(_universityId).then(response => {
        form.value = response.data
        open.value = true
        title.value = "修改院校信息"
    })
}

/** 提交按钮 */
function submitForm() {
    proxy.$refs["universityRef"].validate(valid => {
        if (valid) {
            if (form.value.id != null) {
                updateUniversity(form.value).then(response => {
                    proxy.$modal.msgSuccess("修改成功")
                    open.value = false
                    getList()
                })
            } else {
                addUniversity(form.value).then(response => {
                    proxy.$modal.msgSuccess("新增成功")
                    open.value = false
                    getList()
                })
            }
        }
    })
}

/** 删除按钮操作 */
function handleDelete(row) {
    const _universityIds = row.id || ids.value
    proxy.$modal.confirm('是否确认删除院校信息编号为"' + _universityIds + '"的数据项？').then(function() {
        return delUniversity(_universityIds)
    }).then(() => {
        getList()
        proxy.$modal.msgSuccess("删除成功")
    }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport() {
    proxy.download('system/university/export', {
        ...queryParams.value
    }, `university_${new Date().getTime()}.xlsx`)
}

// 文件提交处理
function submitUpload() {
    uploadRef.value.submit();
}
// 文件上传中处理
function handleFileUploadProgress(event, file, fileList) {
    upload.isUploading = true;
}

// 文件上传成功处理
function handleFileSuccess(response, file, fileList) {
    upload.isUploading = false;
    this.form.filePath = response.url;
    if (response.code !== 200) {
        this.msgError(response.msg)
    } else {
        this.msgSuccess(response.msg);
    }
}

getList()
</script>
