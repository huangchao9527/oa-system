import { Routes, Route, Navigate } from 'react-router-dom';
import BasicLayout from '@/layouts/BasicLayout';
import Login from '@/pages/login';
import Dashboard from '@/pages/dashboard';
import Forbidden from '@/pages/403';
import NotFound from '@/pages/404';
import AuthGuard from '@/components/Auth/AuthGuard';

export default function App() {
  return (
    <Routes>
      <Route path="/login" element={<Login />} />
      <Route path="/403" element={<Forbidden />} />
      <Route path="/404" element={<NotFound />} />
      <Route
        path="/*"
        element={
          <AuthGuard>
            <BasicLayout />
          </AuthGuard>
        }
      />
      <Route path="/" element={<Navigate to="/dashboard" replace />} />
    </Routes>
  );
}
