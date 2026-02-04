import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom';
import { AuthProvider } from './contexts/AuthContext';
import HomePage from './pages/HomePage';
import LoginPage from './pages/LoginPage';
import RegisterPage from './pages/RegisterPage';
import VehiclesPage from './pages/VehiclesPage';
import RentalPage from './pages/RentalPage';
import PartnersPage from './pages/PartnersPage';
import RoutePage from './pages/RoutePage';
import PortalPage from './pages/PortalPage';
import StoriesPage from './pages/StoriesPage';
import MyPage from './pages/MyPage';
import AdminPage from './pages/AdminPage';

function App() {
  return (
    <AuthProvider>
      <BrowserRouter>
        <Routes>
          <Route path="/" element={<HomePage />} />
          <Route path="/login" element={<LoginPage />} />
          <Route path="/register" element={<RegisterPage />} />
          <Route path="/vehicles" element={<VehiclesPage />} />
          <Route path="/rental" element={<RentalPage />} />
          <Route path="/partners" element={<PartnersPage />} />
          <Route path="/route" element={<RoutePage />} />
          <Route path="/portal" element={<PortalPage />} />
          <Route path="/portal/stories" element={<StoriesPage />} />
          <Route path="/mypage" element={<MyPage />} />
          <Route path="/admin/*" element={<AdminPage />} />
          <Route path="*" element={<Navigate to="/" replace />} />
        </Routes>
      </BrowserRouter>
    </AuthProvider>
  );
}

export default App;
