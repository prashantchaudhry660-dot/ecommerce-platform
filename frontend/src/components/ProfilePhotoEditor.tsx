import React, { useState } from 'react';
import { toast } from 'sonner';
import { api } from '../api/client';
import { useAuthStore } from '../store/authStore';
import { Avatar } from './Avatar';

/** Lets the logged-in user paste an image URL, preview it and save it as their profile photo. */
export const ProfilePhotoEditor: React.FC = () => {
  const { user, setUser } = useAuthStore();
  const [open, setOpen] = useState(false);
  const [url, setUrl] = useState(user?.avatarUrl || '');
  const [saving, setSaving] = useState(false);

  if (!user) return null;

  const save = async (value: string) => {
    setSaving(true);
    try {
      const updated = await api.auth.updateProfilePhoto(value.trim());
      setUser(updated);
      setUrl(updated.avatarUrl || '');
      toast.success(updated.avatarUrl ? 'Profile photo updated' : 'Profile photo removed');
      setOpen(false);
    } catch (e: any) {
      toast.error(e?.response?.data?.message || 'Could not save photo');
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="mt-2">
      <button type="button" onClick={() => setOpen(!open)} className="text-[11px] font-bold text-primary hover:underline">
        {open ? 'Cancel' : 'Change photo'}
      </button>
      {open && (
        <div className="mt-2 p-3 rounded-2xl bg-surface-100 border border-border space-y-2 max-w-xs">
          <div className="flex items-center gap-3">
            <Avatar name={user.fullName} src={url} className="w-12 h-12 rounded-2xl" />
            <input
              value={url}
              onChange={(e) => setUrl(e.target.value)}
              placeholder="Paste image URL (https://...)"
              className="flex-1 min-w-0 px-2 py-1.5 rounded-xl border border-border bg-card text-xs text-foreground"
            />
          </div>
          <div className="flex gap-2">
            <button disabled={saving} onClick={() => save(url)} className="px-3 py-1 rounded-xl bg-primary text-white text-xs font-bold disabled:opacity-50">
              Save
            </button>
            {user.avatarUrl && (
              <button disabled={saving} onClick={() => save('')} className="px-3 py-1 rounded-xl border border-border text-xs font-bold text-foreground">
                Remove
              </button>
            )}
          </div>
        </div>
      )}
    </div>
  );
};
