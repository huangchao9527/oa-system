package com.oa.approval.entity;

import com.oa.approval.entity.json.ApprInitiator;
import org.apache.ibatis.type.BaseTypeHandler;
import org.apache.ibatis.type.JdbcType;
import org.apache.ibatis.type.MappedTypes;

import com.fasterxml.jackson.databind.ObjectMapper;

import java.sql.CallableStatement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * initiators JSON → ApprInitiator
 */
@MappedTypes(ApprInitiator.class)
public class ApprInitiatorHandler extends BaseTypeHandler<ApprInitiator> {

    private static final ObjectMapper MAPPER = new ObjectMapper();

    @Override
    public void setNonNullParameter(PreparedStatement ps, int i, ApprInitiator parameter, JdbcType jdbcType) throws SQLException {
        try {
            ps.setString(i, MAPPER.writeValueAsString(parameter));
        } catch (Exception e) {
            throw new SQLException("序列化 initiators 失败", e);
        }
    }

    @Override
    public ApprInitiator getNullableResult(ResultSet rs, String columnName) throws SQLException {
        return parse(rs.getString(columnName));
    }

    @Override
    public ApprInitiator getNullableResult(ResultSet rs, int columnIndex) throws SQLException {
        return parse(rs.getString(columnIndex));
    }

    @Override
    public ApprInitiator getNullableResult(CallableStatement cs, int columnIndex) throws SQLException {
        return parse(cs.getString(columnIndex));
    }

    private ApprInitiator parse(String json) {
        if (json == null || json.isEmpty()) return null;
        try {
            return MAPPER.readValue(json, ApprInitiator.class);
        } catch (Exception e) {
            throw new RuntimeException("反序列化 initiators 失败: " + json, e);
        }
    }
}
