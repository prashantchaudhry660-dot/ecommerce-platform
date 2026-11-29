import React, { useState } from 'react';

interface AvatarProps {
  name: string;
  src?: string | null;
  className?: string;
}

/** Round user photo; falls back to the first letter of the name if there is no photo or it fails to load. */
export const Avatar: React.FC<AvatarProps> = ({ name, src, className = 'w-6 h-6 rounded-xl' }) => {
  const [failed, setFailed] = useState(false);
  if (src && !failed) {
    return <img src={src} alt={name} onError={() => setFailed(true)} className={`${className} object-cover shrink-0`} />;
  }
  return (
    <div className={`${className} bg-primary/20 text-primary flex items-center justify-center font-bold shrink-0`}>
      {name.charAt(0).toUpperCase()}
    </div>
  );
};
