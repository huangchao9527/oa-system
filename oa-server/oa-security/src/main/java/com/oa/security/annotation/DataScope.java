package com.oa.security.annotation;

import java.lang.annotation.*;

/**
 * 数据权限注解，标注在 Mapper 方法上实现数据范围过滤。
 * 在 MyBatis 拦截器中解析。
 */
@Target(ElementType.METHOD)
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface DataScope {

    /** SQL 中的部门列名 */
    String deptColumn() default "dept_id";

    /** SQL 中的用户列名 */
    String userColumn() default "user_id";
}
