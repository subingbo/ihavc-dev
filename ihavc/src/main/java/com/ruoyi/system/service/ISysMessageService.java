package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysMessage;
import com.ruoyi.system.domain.dto.SysMessageBatchDto;
import com.ruoyi.system.domain.vo.SysMessageVo;

/**
 * 消息Service接口
 * 
 * @author ruoyi
 * @date 2025-12-20
 */
public interface ISysMessageService 
{
    /**
     * 查询消息
     * 
     * @param messageId 消息主键
     * @return 消息
     */
    public SysMessage selectSysMessageByMessageId(Long messageId);

    /**
     * 查询消息详细信息（包含认证资料）
     * 
     * @param messageId 消息主键
     * @return 消息VO
     */
    public SysMessageVo selectSysMessageVoByMessageId(Long messageId);

    /**
     * 查询消息列表
     * 
     * @param sysMessage 消息
     * @return 消息集合
     */
    public List<SysMessage> selectSysMessageList(SysMessage sysMessage);

    /**
     * 新增消息
     * 
     * @param sysMessage 消息
     * @return 结果
     */
    public int insertSysMessage(SysMessage sysMessage);

    /**
     * 批量新增消息
     * 
     * @param messageList 消息列表
     * @return 结果
     */
    public int insertSysMessageBatch(List<SysMessage> messageList);

    /**
     * 批量发送消息（公共字段+接收者列表）
     * 
     * @param batchDto 批量消息DTO
     * @return 结果
     */
    public int insertSysMessageBatchByDto(SysMessageBatchDto batchDto);

    /**
     * 修改消息
     * 
     * @param sysMessage 消息
     * @return 结果
     */
    public int updateSysMessage(SysMessage sysMessage);

    /**
     * 批量删除消息
     * 
     * @param messageIds 需要删除的消息主键集合
     * @return 结果
     */
    public int deleteSysMessageByMessageIds(Long[] messageIds);

    /**
     * 删除消息信息
     * 
     * @param messageId 消息主键
     * @return 结果
     */
    public int deleteSysMessageByMessageId(Long messageId);
}
