package com.oa.approval.entity;

import com.oa.approval.entity.json.ApprFlowNode;
import org.apache.ibatis.type.BaseTypeHandler;
import org.apache.ibatis.type.JdbcType;
import org.apache.ibatis.type.MappedTypes;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.sql.CallableStatement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

/**
 * flow_nodes JSON → List<ApprFlowNode>
 */
@MappedTypes(List.class)
public class ApprFlowNodeListHandler extends BaseTypeHandler<List<ApprFlowNode>> {

    private static final ObjectMapper MAPPER = new ObjectMapper();
    private static final TypeReference<List<ApprFlowNode>> TYPE = new TypeReference<List<ApprFlowNode>>() {};

    @Override
    public void setNonNullParameter(PreparedStatement ps, int i, List<ApprFlowNode> parameter, JdbcType jdbcType) throws SQLException {
        try {
            ps.setString(i, MAPPER.writeValueAsString(parameter));
        } catch (Exception e) {
            throw new SQLException("序列化 flow_nodes 失败", e);
        }
    }

    @Override
    public List<ApprFlowNode> getNullableResult(ResultSet rs, String columnName) throws SQLException {
        return parse(rs.getString(columnName));
    }

    @Override
    public List<ApprFlowNode> getNullableResult(ResultSet rs, int columnIndex) throws SQLException {
        return parse(rs.getString(columnIndex));
    }

    @Override
    public List<ApprFlowNode> getNullableResult(CallableStatement cs, int columnIndex) throws SQLException {
        return parse(cs.getString(columnIndex));
    }

    private List<ApprFlowNode> parse(String json) {
        if (json == null || json.isEmpty()) return null;
        try {
            return MAPPER.readValue(json, TYPE);
        } catch (Exception e) {
            throw new RuntimeException("反序列化 flow_nodes 失败: " + json, e);
        }
    }
}
