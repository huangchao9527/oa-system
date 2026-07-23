import axios from 'axios';
import { message } from 'antd';

const request = axios.create({
  baseURL: '/api/v1',
  timeout: 30000,
});

request.interceptors.request.use((config) => {
  const stored = localStorage.getItem('oa-user');
  if (stored) {
    try {
      const user = JSON.parse(stored);
      if (user.state?.token) {
        config.headers.Authorization = `Bearer ${user.state.token}`;
      }
    } catch {}
  }
  return config;
});

request.interceptors.response.use(
  (response) => {
    const { data } = response;
    if (data.code !== 200) {
      message.error(data.message || '请求失败');
      return Promise.reject(new Error(data.message));
    }
    return data;
  },
  (error) => {
    if (error.response?.status === 401) {
      localStorage.removeItem('oa-user');
      window.location.href = '/login';
    } else if (error.response?.status === 403) {
      message.error('无此操作权限');
    } else {
      message.error(error.message || '网络错误');
    }
    return Promise.reject(error);
  },
);

export default request;
