import Layout from '../components/Layout';
import { Calendar } from 'lucide-react';

export default function RentalPage() {
  return (
    <Layout>
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div className="text-center mb-12">
          <h1 className="text-4xl font-bold text-gray-800 mb-4">レンタル</h1>
          <p className="text-xl text-gray-600">
            お好みのキャンピングカーをレンタルできます
          </p>
        </div>

        <div className="text-center py-12 bg-white rounded-xl shadow">
          <Calendar className="h-16 w-16 text-gray-400 mx-auto mb-4" />
          <p className="text-gray-600">レンタル機能は準備中です</p>
        </div>
      </div>
    </Layout>
  );
}
