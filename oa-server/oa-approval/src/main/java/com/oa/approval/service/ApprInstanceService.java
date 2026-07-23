package com.oa.approval.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.oa.approval.entity.ApprInstance;

import java.math.BigDecimal;
import java.util.Map;

public interface ApprInstanceService extends IService<ApprInstance> {

    ApprInstance submitLeave(Long applicantId, String title,
                             String leaveType, String startDate, String endDate,
                             BigDecimal duration, String reason);

    ApprInstance submitExpense(Long applicantId, String title,
                               String expenseType, BigDecimal amount, String reason, Integer receiptCount);

    ApprInstance submitTravel(Long applicantId, String title,
                              String destination, String startDate, String endDate, Integer days, String purpose);

    ApprInstance submitSeal(Long applicantId, String title,
                            String sealType, String docName, Integer copies, String reason);

    ApprInstance submitOvertime(Long applicantId, String title,
                                String startTime, String endTime, BigDecimal hours, String reason);

    ApprInstance submitPurchase(Long applicantId, String title,
                                String itemName, Integer quantity, BigDecimal estimatedAmount, String reason);

    Page<Map<String, Object>> getTodoList(Long userId, int page, int size);

    Map<String, Object> getTaskDetail(Long instanceId, Long userId);

    void approve(Long userId, Long instanceId, String comment);

    void reject(Long userId, Long instanceId, String comment);

    Page<Map<String, Object>> getDoneList(Long userId, int page, int size);

    void cancel(Long userId, Long instanceId);
}
