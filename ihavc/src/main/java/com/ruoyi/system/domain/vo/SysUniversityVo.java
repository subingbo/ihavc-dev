package com.ruoyi.system.domain.vo;

import com.ruoyi.system.domain.LabelInfo;
import com.ruoyi.system.domain.SysUniversity;

import java.util.List;

public class SysUniversityVo extends SysUniversity {

    private static final long serialVersionUID = 1L;

    private List<Long> labelIds;

    private List<Long> characIds;

    public List<Long> getLabelIds() {
        return labelIds;
    }

    public void setLabelIds(List<Long> labelIds) {
        this.labelIds = labelIds;
    }

    public List<Long> getCharacIds() {
        return characIds;
    }

    public void setCharacId(List<Long> characId) {
        this.characIds = characId;
    }
}
