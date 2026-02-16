
export type Brand<K, T> = K & { readonly __brand: T };

export type UUID = Brand<string, 'UUID'>;
export type CreationDate = Brand<Date, 'CreationDate'>;
export type UpdateDate = Brand<Date, 'UpdateDate'>;


export function isUUID(value: string): value is UUID {
  // Regex simple de UUID v4
  const uuidRegex = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
  return uuidRegex.test(value);
}

// 3. Una función helper para "castear" de forma segura
export function parseUUID(value: string): UUID {
  if (!isUUID(value)) {
    throw new Error(`El valor "${value}" no es un UUID válido.`);
  }
  return value; // TypeScript ahora sabe que esto es un UUID
}