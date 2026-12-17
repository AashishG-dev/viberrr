import React from 'react';
import { useNavigate } from 'react-router-dom';
import { ArrowLeft } from 'lucide-react';

export default function NotFoundPage() {
  const navigate = useNavigate();

  return (
    <div className="w-full min-h-[70vh] flex flex-col items-center justify-center px-4 text-center space-y-4">
      <span className="text-xs font-mono text-zinc-500">404</span>
      <h1 className="font-space text-2xl font-semibold text-white">Page not found</h1>
      <p className="text-sm text-zinc-400 max-w-sm">
        The page you are looking for does not exist.
      </p>
      <button
        onClick={() => navigate('/')}
        className="flex items-center gap-2 px-4 py-2 rounded-full bg-white text-black text-xs font-medium cursor-pointer"
      >
        <ArrowLeft className="w-3.5 h-3.5" />
        <span>Back to Home</span>
      </button>
    </div>
  );
}
