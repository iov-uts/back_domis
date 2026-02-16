import { env } from './env.js';
import pgPromise, { IEventContext, IInitOptions } from 'pg-promise';

const initOptions =   {
  connect(e: any) {
    console.log("Connected to database", e)
  }
}

const pgp = pgPromise(initOptions)

const cn = {
    host: env.db.host,
    port: env.db.port,
    database: env.db.name,
    user: env.db.user,
    password: env.db.password,
    max: 30 // use up to 30 connections

    // "types" - in case you want to set custom type parsers on the pool level
};

export const db = pgp(cn);







