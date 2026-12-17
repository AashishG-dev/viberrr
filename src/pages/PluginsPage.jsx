import React, { useState, useEffect } from 'react';
import { Blocks, Search, RotateCw, Zap, Radio, FileText, Disc, Flame, Activity, Waves } from 'lucide-react';
import { pluginManager } from '../services/plugins/PluginManager';
import { useAudio } from '../context/AudioContext';

export default function PluginsPage() {
  const [activeTab, setActiveTab] = useState('installed');
  const [searchQuery, setSearchQuery] = useState('');
  const [plugins, setPlugins] = useState(() => pluginManager.getPlugins());
  const [isRefreshing, setIsRefreshing] = useState(false);
  const { showToast } = useAudio();

  useEffect(() => {
    const unsub = pluginManager.subscribe((newPlugins) => {
      setPlugins([...newPlugins]);
    });
    pluginManager.measureAllLatencies();
    return unsub;
  }, []);

  const installedList = plugins.filter((p) => p.installed);
  const storeList = plugins.filter(
    (p) =>
      !searchQuery ||
      p.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
      p.description.toLowerCase().includes(searchQuery.toLowerCase())
  );

  const visibleList = activeTab === 'installed' ? installedList : storeList;

  const handleRefreshLatency = async (id) => {
    setIsRefreshing(true);
    await pluginManager.measureLatency(id);
    setIsRefreshing(false);
    showToast?.('Provider latency checked');
  };

  const renderIcon = (iconKey) => {
    const cls = 'w-4 h-4 text-zinc-300';
    switch (iconKey) {
      case 'spotify':
        return <Activity className={cls} />;
      case 'youtube':
        return <Waves className={cls} />;
      case 'zap':
        return <Zap className={cls} />;
      case 'soundcloud':
        return <Flame className={cls} />;
      case 'bandcamp':
        return <Radio className={cls} />;
      case 'lyrics':
        return <FileText className={cls} />;
      case 'discogs':
        return <Disc className={cls} />;
      default:
        return <Blocks className={cls} />;
    }
  };

  return (
    <div className="w-full max-w-[1200px] mx-auto px-4 sm:px-6 lg:px-8 pt-6 pb-36 space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <h1 className="font-space text-2xl sm:text-3xl font-semibold tracking-tight text-white">
            Sources & Modules
          </h1>
          <p className="text-sm text-zinc-400 mt-1">
            Manage streaming providers and metadata resolvers.
          </p>
        </div>

        <div className="flex items-center gap-1.5 p-1 rounded-xl bg-[#111114] border border-white/[0.07]">
          <button
            onClick={() => setActiveTab('installed')}
            className={`px-3 py-1.5 rounded-lg text-xs font-medium cursor-pointer ${
              activeTab === 'installed' ? 'bg-white text-black' : 'text-zinc-400 hover:text-white'
            }`}
          >
            Installed ({installedList.length})
          </button>
          <button
            onClick={() => setActiveTab('store')}
            className={`px-3 py-1.5 rounded-lg text-xs font-medium cursor-pointer ${
              activeTab === 'store' ? 'bg-white text-black' : 'text-zinc-400 hover:text-white'
            }`}
          >
            All ({plugins.length})
          </button>
        </div>
      </div>

      {activeTab === 'store' && (
        <div className="relative max-w-md">
          <Search className="w-4 h-4 text-zinc-500 absolute left-3.5 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            placeholder="Filter modules..."
            className="w-full pl-10 pr-4 py-2 rounded-xl bg-[#111114] border border-white/[0.08] text-sm text-zinc-100 placeholder-zinc-500 focus:outline-none focus:border-white/25"
          />
        </div>
      )}

      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        {visibleList.map((plugin) => (
          <div
            key={plugin.id}
            className="p-5 rounded-2xl bg-[#111114] border border-white/[0.06] flex flex-col justify-between gap-4"
          >
            <div className="flex items-start justify-between gap-3">
              <div className="flex items-start gap-3">
                <div className="w-10 h-10 rounded-xl bg-white/[0.05] border border-white/[0.08] flex items-center justify-center flex-shrink-0">
                  {renderIcon(plugin.icon)}
                </div>
                <div>
                  <div className="text-sm font-medium text-white">{plugin.name}</div>
                  <div className="text-xs text-zinc-400 mt-1 leading-relaxed">{plugin.description}</div>
                </div>
              </div>
            </div>

            <div className="flex items-center justify-between pt-3 border-t border-white/[0.05]">
              <button
                onClick={() => handleRefreshLatency(plugin.id)}
                className="flex items-center gap-1.5 text-xs text-zinc-500 hover:text-zinc-200 cursor-pointer"
              >
                <RotateCw className={`w-3 h-3 ${isRefreshing ? 'animate-spin' : ''}`} />
                <span className="tabular-nums">{plugin.latencyMs}ms</span>
              </button>

              <div className="flex items-center gap-2">
                {!plugin.installed ? (
                  <button
                    onClick={() => {
                      pluginManager.installPlugin(plugin.id);
                      showToast?.(`Installed ${plugin.name}`);
                    }}
                    className="px-3 py-1.5 rounded-lg bg-white text-black text-xs font-medium cursor-pointer"
                  >
                    Install
                  </button>
                ) : (
                  <button
                    onClick={() => {
                      pluginManager.togglePluginEnabled(plugin.id);
                      showToast?.(`${plugin.name} ${plugin.enabled ? 'disabled' : 'enabled'}`);
                    }}
                    className={`px-3 py-1.5 rounded-lg text-xs font-medium border cursor-pointer ${
                      plugin.enabled
                        ? 'bg-emerald-500/15 text-emerald-300 border-emerald-500/30'
                        : 'bg-white/[0.04] text-zinc-400 border-white/[0.08]'
                    }`}
                  >
                    {plugin.enabled ? 'Enabled' : 'Disabled'}
                  </button>
                )}
              </div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
