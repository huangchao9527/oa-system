package com.oa.attendance.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.math.BigDecimal;

@TableName("att_leave_quota")
public class AttLeaveQuota implements Serializable {
    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;
    private Long userId;
    private Integer year;
    private BigDecimal annual;
    private BigDecimal sick;
    private BigDecimal personal;
    private BigDecimal usedAnnual;
    private BigDecimal usedSick;
    private BigDecimal usedPersonal;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Integer getYear() { return year; }
    public void setYear(Integer year) { this.year = year; }
    public BigDecimal getAnnual() { return annual; }
    public void setAnnual(BigDecimal annual) { this.annual = annual; }
    public BigDecimal getSick() { return sick; }
    public void setSick(BigDecimal sick) { this.sick = sick; }
    public BigDecimal getPersonal() { return personal; }
    public void setPersonal(BigDecimal personal) { this.personal = personal; }
    public BigDecimal getUsedAnnual() { return usedAnnual; }
    public void setUsedAnnual(BigDecimal usedAnnual) { this.usedAnnual = usedAnnual; }
    public BigDecimal getUsedSick() { return usedSick; }
    public void setUsedSick(BigDecimal usedSick) { this.usedSick = usedSick; }
    public BigDecimal getUsedPersonal() { return usedPersonal; }
    public void setUsedPersonal(BigDecimal usedPersonal) { this.usedPersonal = usedPersonal; }
}
