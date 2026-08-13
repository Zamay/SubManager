import { cn } from "@/lib/utils";

interface LogoProps {
  className?: string;
}

function BrandMark({
  src,
  label,
  className,
}: {
  src: string;
  label: string;
  className?: string;
}) {
  return (
    <img
      src={src}
      alt={label}
      className={cn("inline-block shrink-0 select-none object-contain", className)}
    />
  );
}

export function LogoIcon({ className }: LogoProps) {
  return (
    <BrandMark
      src="/assets/logos/logo.png"
      label="SubManager logo"
      className={className}
    />
  );
}

export function LogoWithName({ className }: LogoProps) {
  return (
    <BrandMark
      src="/assets/logos/logo-name-vertical.png"
      label="SubManager"
      className={className}
    />
  );
}
