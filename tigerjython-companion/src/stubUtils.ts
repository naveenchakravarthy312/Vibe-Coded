import * as path from 'path';

function normalizeForCompare(targetPath: string, platform: NodeJS.Platform): string {
  const normalized = path.normalize(targetPath);
  return platform === 'win32' ? normalized.toLowerCase() : normalized;
}

function isOldExtensionStubPath(candidate: string): boolean {
  const normalized = candidate.replace(/\\/g, '/').toLowerCase();
  return (
    normalized.endsWith('/tigerjython-companion/stubs') ||
    /\/tigerjython-companion-[^/]+\/stubs$/.test(normalized)
  );
}

/**
 * Compute updated extraPaths array containing `stubsPath`, removing any stale
 * paths from older installs/versions of tigerjython-companion.
 */
export function computeUpdatedExtraPaths(
  existingPaths: string[] | undefined,
  stubsPath: string,
  platform: NodeJS.Platform = process.platform
): { paths: string[]; changed: boolean } {
  const current = Array.isArray(existingPaths) ? [...existingPaths] : [];
  const targetNorm = normalizeForCompare(stubsPath, platform);

  const filtered = current.filter((entry) => {
    const entryNorm = normalizeForCompare(entry, platform);
    if (entryNorm === targetNorm) {
      return true;
    }
    return !isOldExtensionStubPath(entry);
  });

  const alreadyPresent = filtered.some(
    (entry) => normalizeForCompare(entry, platform) === targetNorm
  );

  const next = alreadyPresent ? filtered : [...filtered, stubsPath];
  const changed =
    next.length !== current.length || next.some((val, idx) => val !== current[idx]);

  return { paths: next, changed };
}
