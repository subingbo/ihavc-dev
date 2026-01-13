  package com.ruoyi.system.service.impl;

import java.util.ArrayList;
import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.system.domain.dto.SysMessageBatchDto;
import com.ruoyi.system.domain.vo.SysMessageVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysMessageMapper;
import com.ruoyi.system.domain.SysMessage;
import com.ruoyi.system.service.ISysMessageService;

/**
 * 消息Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-20
 */
@Service
public class SysMessageServiceImpl implements ISysMessageService 
{
    @Autowired
    private SysMessageMapper sysMessageMapper;

    /**
     * 查询消息
     * 
     * @param messageId 消息主键
     * @return 消息
     */
    @Override
    public SysMessage selectSysMessageByMessageId(Long messageId)
    {
        return sysMessageMapper.selectSysMessageByMessageId(messageId);
    }

    /**
     * 查询消息详细信息（包含认证资料）
     * 
     * @param messageId 消息主键
     * @return 消息VO
     */
    @Override
    public SysMessageVo selectSysMessageVoByMessageId(Long messageId)
    {
        return sysMessageMapper.selectSysMessageVoByMessageId(messageId);
    }

    /**
     * 查询消息列表
     * 
     * @param sysMessage 消息
     * @return 消息
     */
    @Override
    public List<SysMessage> selectSysMessageList(SysMessage sysMessage)
    {
        return sysMessageMapper.selectSysMessageList(sysMessage);
    }

    /**
     * 新增消息
     * 
     * @param sysMessage 消息
     * @return 结果
     */
    @Override
    public int insertSysMessage(SysMessage sysMessage)
    {
        sysMessage.setCreateTime(DateUtils.getNowDate());
        return sysMessageMapper.insertSysMessage(sysMessage);
    }

    /**
     * 批量新增消息
     * 
     * @param messageList 消息列表
     * @return 结果
     */
    @Override
    public int insertSysMessageBatch(List<SysMessage> messageList)
    {
        if (messageList == null || messageList.isEmpty())
        {
            return 0;
        }
        
        // 为每条消息设置创建时间
        for (SysMessage message : messageList)
        {
            message.setCreateTime(DateUtils.getNowDate());
        }
        
        return sysMessageMapper.insertSysMessageBatch(messageList);
    }

    /**
     * 批量发送消息（公共字段+接收者列表）
     * 
     * @param batchDto 批量消息DTO
     * @return 结果
     */
    @Override
    public int insertSysMessageBatchByDto(SysMessageBatchDto batchDto)
    {
        if (batchDto == null || batchDto.getRecipients() == null || batchDto.getRecipients().isEmpty())
        {
            return 0;
        }

        // 根据DTO构建消息列表
        List<SysMessage> messageList = new ArrayList<>();
        for (SysMessageBatchDto.Recipient recipient : batchDto.getRecipients())
        {
            SysMessage message = new SysMessage();
            // 设置公共字段
            message.setTitle(batchDto.getTitle());
            message.setContent(batchDto.getContent());
            message.setType(batchDto.getType());
            message.setImportant(batchDto.getImportant());
            message.setFromUser(batchDto.getFromUser());
            message.setLectureId(batchDto.getLectureId());
            message.setStartTime(batchDto.getStartTime());
            message.setEndTime(batchDto.getEndTime());
            // 设置接收者信息
            message.setToId(recipient.getToId());
            message.setToName(recipient.getToName());
            message.setToDept(recipient.getToDept());
            // 设置默认状态
            message.setStatus("0"); // 未读
            message.setHandleStatus("0"); // 未处理
            message.setCreateTime(DateUtils.getNowDate());
            
            messageList.add(message);
        }

        return sysMessageMapper.insertSysMessageBatch(messageList);
    }

    /**
     * 修改消息
     * 
     * @param sysMessage 消息
     * @return 结果
     */
    @Override
    public int updateSysMessage(SysMessage sysMessage)
    {
        sysMessage.setUpdateTime(DateUtils.getNowDate());
        return sysMessageMapper.updateSysMessage(sysMessage);
    }

    /**
     * 批量删除消息
     * 
     * @param messageIds 需要删除的消息主键
     * @return 结果
     */
    @Override
    public int deleteSysMessageByMessageIds(Long[] messageIds)
    {
        return sysMessageMapper.deleteSysMessageByMessageIds(messageIds);
    }

    /**
     * 删除消息信息
     * 
     * @param messageId 消息主键
     * @return 结果
     */
    @Override
    public int deleteSysMessageByMessageId(Long messageId)
    {
        return sysMessageMapper.deleteSysMessageByMessageId(messageId);
    }
}
