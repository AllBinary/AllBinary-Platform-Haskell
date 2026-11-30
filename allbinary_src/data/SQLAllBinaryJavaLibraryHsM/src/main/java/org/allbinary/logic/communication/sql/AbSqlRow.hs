{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
module AbSqlRow (module AbSqlRow, module AbSqlColumn) where

import AbSqlColumn hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getValue, getValue_super, getValue_impl, updateWhere_j3, updateWhere_j3_super, updateWhere_j3_impl, updateWhere, updateWhere_j2, updateWhere_j2_super, updateWhere_j2_impl, updateWhere, deleteWhere_j2, deleteWhere_j2_super, deleteWhere_j2_impl, deleteWhere, deleteWhere_j1, deleteWhere_j1_super, deleteWhere_j1_impl, deleteWhere, insert, insert_super, insert_impl, getRow, getRow_super, getRow_impl, getRows_j1, getRows_j1_super, getRows_j1_impl, getRows, getRows_j2, getRows_j2_super, getRows_j2_impl, getRows, getAllRows, getAllRows_super, getAllRows_impl, getRowsWhereBetween_j4, getRowsWhereBetween_j4_super, getRowsWhereBetween_j4_impl, getRowsWhereBetween, getRowsWhereBetween_j3, getRowsWhereBetween_j3_super, getRowsWhereBetween_j3_impl, getRowsWhereBetween, logUtil, eQUAL_QUOTE, eSCAPE_QUOTES, gET_ROW, mETHOD_GET_ROW, mETHOD_GET_ROWS, mETHOD_GET_ALL_ROWS, mETHOD_UPDATE_WHERE, mETHOD_GET_ROWS_WHERE_BETWEEN, mETHOD_DELETE_WHERE, rOW_VALUE_LABEL, rOW_VALUES_LABEL, nO_RESULTS_IN_RESULT_SET, cOLUMN_NAME_LABEL, iNSERT_END)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified Any -- same package or java.lang
import qualified CommonSeps -- same package or java.lang
import qualified StdUtil -- same package or java.lang
import qualified SqlStrings -- same package or java.lang
import qualified AbSqlTable -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified ResultSet -- java.sql.ResultSet
import qualified ResultSetMetaData -- java.sql.ResultSetMetaData
import qualified HashMap -- java.util.HashMap
import qualified Set -- java.util.Set
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified DbConnectionInfo -- org.allbinary.business.init.db.DbConnectionInfo
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StringValidationUtil -- org.allbinary.logic.string.StringValidationUtil
import qualified Replace -- org.allbinary.logic.string.regex.replace.Replace
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified AbSqlColumn

default (Int, Int64, Double)

data AbSqlRow = AbSqlRow
    { header_ :: JavaHeader
    , base :: AbSqlColumn.AbSqlColumn
    , logUtil :: IORef (LogUtil.LogUtil)
    , eQUAL_QUOTE :: IORef (String)
    , eSCAPE_QUOTES :: IORef (String)
    , gET_ROW :: IORef (String)
    , mETHOD_GET_ROW :: IORef (String)
    , mETHOD_GET_ROWS :: IORef (String)
    , mETHOD_GET_ALL_ROWS :: IORef (String)
    , mETHOD_UPDATE_WHERE :: IORef (String)
    , mETHOD_GET_ROWS_WHERE_BETWEEN :: IORef (String)
    , mETHOD_DELETE_WHERE :: IORef (String)
    , rOW_VALUE_LABEL :: IORef (String)
    , rOW_VALUES_LABEL :: IORef (String)
    , nO_RESULTS_IN_RESULT_SET :: IORef (String)
    , cOLUMN_NAME_LABEL :: IORef (String)
    , iNSERT_END :: IORef (String)
    }

instance JavaNull AbSqlRow where
    javaNull = javaNullRecord "AbSqlRow"

instance JavaEquals AbSqlRow where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AbSqlRow where
    (==) = jrecordEquals

instance JavaObjectClass AbSqlRow where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.sql.AbSqlRow"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AbSqlColumn.AbSqlColumn) a => JavaFieldOf.JFieldOf n AbSqlRow a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AbSqlRow a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eQUAL_QUOTE" AbSqlRow a where
    jfieldOf object = object.eQUAL_QUOTE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eSCAPE_QUOTES" AbSqlRow a where
    jfieldOf object = object.eSCAPE_QUOTES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gET_ROW" AbSqlRow a where
    jfieldOf object = object.gET_ROW

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_GET_ROW" AbSqlRow a where
    jfieldOf object = object.mETHOD_GET_ROW

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_GET_ROWS" AbSqlRow a where
    jfieldOf object = object.mETHOD_GET_ROWS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_GET_ALL_ROWS" AbSqlRow a where
    jfieldOf object = object.mETHOD_GET_ALL_ROWS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_UPDATE_WHERE" AbSqlRow a where
    jfieldOf object = object.mETHOD_UPDATE_WHERE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_GET_ROWS_WHERE_BETWEEN" AbSqlRow a where
    jfieldOf object = object.mETHOD_GET_ROWS_WHERE_BETWEEN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_DELETE_WHERE" AbSqlRow a where
    jfieldOf object = object.mETHOD_DELETE_WHERE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rOW_VALUE_LABEL" AbSqlRow a where
    jfieldOf object = object.rOW_VALUE_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rOW_VALUES_LABEL" AbSqlRow a where
    jfieldOf object = object.rOW_VALUES_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nO_RESULTS_IN_RESULT_SET" AbSqlRow a where
    jfieldOf object = object.nO_RESULTS_IN_RESULT_SET

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOLUMN_NAME_LABEL" AbSqlRow a where
    jfieldOf object = object.cOLUMN_NAME_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNSERT_END" AbSqlRow a where
    jfieldOf object = object.iNSERT_END

newRecord_ :: IO AbSqlRow
newRecord_ = do
    base <- AbSqlColumn.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    eQUAL_QUOTE <- newIORef ""
    eSCAPE_QUOTES <- newIORef ""
    gET_ROW <- newIORef ""
    mETHOD_GET_ROW <- newIORef ""
    mETHOD_GET_ROWS <- newIORef ""
    mETHOD_GET_ALL_ROWS <- newIORef ""
    mETHOD_UPDATE_WHERE <- newIORef ""
    mETHOD_GET_ROWS_WHERE_BETWEEN <- newIORef ""
    mETHOD_DELETE_WHERE <- newIORef ""
    rOW_VALUE_LABEL <- newIORef ""
    rOW_VALUES_LABEL <- newIORef ""
    nO_RESULTS_IN_RESULT_SET <- newIORef ""
    cOLUMN_NAME_LABEL <- newIORef ""
    iNSERT_END <- newIORef ""
    let this = AbSqlRow header_ base logUtil eQUAL_QUOTE eSCAPE_QUOTES gET_ROW mETHOD_GET_ROW mETHOD_GET_ROWS mETHOD_GET_ALL_ROWS mETHOD_UPDATE_WHERE mETHOD_GET_ROWS_WHERE_BETWEEN mETHOD_DELETE_WHERE rOW_VALUE_LABEL rOW_VALUES_LABEL nO_RESULTS_IN_RESULT_SET cOLUMN_NAME_LABEL iNSERT_END
    jregisterLevel header_ this
    jregisterMethod header_ "getValue" (\() -> getValue_impl this)
    jregisterMethod header_ "updateWhere" (\() -> updateWhere_j3_impl this)
    jregisterMethod header_ "updateWhere_2" (\() -> updateWhere_j2_impl this)
    jregisterMethod header_ "deleteWhere" (\() -> deleteWhere_j2_impl this)
    jregisterMethod header_ "deleteWhere_1" (\() -> deleteWhere_j1_impl this)
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "getRow" (\() -> getRow_impl this)
    jregisterMethod header_ "getRows" (\() -> getRows_j1_impl this)
    jregisterMethod header_ "getRows_2" (\() -> getRows_j2_impl this)
    jregisterMethod header_ "getAllRows" (\() -> getAllRows_impl this)
    jregisterMethod header_ "getRowsWhereBetween" (\() -> getRowsWhereBetween_j4_impl this)
    jregisterMethod header_ "getRowsWhereBetween_3" (\() -> getRowsWhereBetween_j3_impl this)
    pure this

initFields_ :: AbSqlRow -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.eQUAL_QUOTE ("=\"")
    jset this.eSCAPE_QUOTES ("\\\"")
    jset this.gET_ROW ("Row Value: ")
    jset this.mETHOD_GET_ROW ("getRow()")
    jset this.mETHOD_GET_ROWS ("getRows()")
    jset this.mETHOD_GET_ALL_ROWS ("getAllRows()")
    jset this.mETHOD_UPDATE_WHERE ("updateWhere()")
    jset this.mETHOD_GET_ROWS_WHERE_BETWEEN ("getRowsWhereBetween()")
    jset this.mETHOD_DELETE_WHERE ("deleteWhere()")
    jset this.rOW_VALUE_LABEL ("Row Value: ")
    jset this.rOW_VALUES_LABEL ("Row Values: ")
    jset this.nO_RESULTS_IN_RESULT_SET ("No Results in ResultSet")
    jset this.cOLUMN_NAME_LABEL ("columnName: ")
    jset this.iNSERT_END ("')")
    pure ()

new_1 :: DbConnectionInfo.DbConnectionInfo -> IO AbSqlRow
new_1 databaseConnectionInfoInterface = do
    this <- newRecord_
    init_1 this databaseConnectionInfoInterface
    pure this

init_1 :: AbSqlRow -> DbConnectionInfo.DbConnectionInfo -> IO ()
init_1 this databaseConnectionInfoInterface = do
        AbSqlColumn.init_1 this.base (databaseConnectionInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


getValue :: (JavaObjectClass this_) => this_ -> String -> IO (String)
getValue object_ a1 = jmethod object_ "getValue" (\() -> (getValue_impl (javaCast object_ :: AbSqlRow))) () a1

getValue_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
getValue_super object_ a1 = (getValue_impl (javaCast object_ :: AbSqlRow)) a1

getValue_impl :: AbSqlRow -> String -> IO (String)
getValue_impl this value = do
    javaCatchReturn $ do
        if (jio (StringValidationUtil.isEmpty ((jio (StringValidationUtil.getInstance))) value)) then do
            javaReturn ((jget ((jget (this).base.base.base.stringUtil)).eMPTY_STRING))
        else do
            javaReturn (value)


updateWhere_j3 :: (JavaObjectClass this_) => this_ -> String -> String -> HashMap.HashMap -> IO (())
updateWhere_j3 object_ a1 a2 a3 = jmethod object_ "updateWhere" (\() -> (updateWhere_j3_impl (javaCast object_ :: AbSqlRow))) () a1 a2 a3

updateWhere_j3_super :: (JavaObjectClass this_) => this_ -> String -> String -> HashMap.HashMap -> IO (())
updateWhere_j3_super object_ a1 a2 a3 = (updateWhere_j3_impl (javaCast object_ :: AbSqlRow)) a1 a2 a3

updateWhere_j3_impl :: AbSqlRow -> String -> String -> HashMap.HashMap -> IO (())
updateWhere_j3_impl this key value updatedKeyValuePairs = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).uPDATE))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).sET))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ jconcatObject StringMaker.toString stringBuffer) this (jget this.mETHOD_UPDATE_WHERE) e)
            ) $ do
            keyArray <- (Set.toArray ((jio (HashMap.keySet updatedKeyValuePairs))))
            size <- jpure ((jlength keyArray))
            forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
                columnName <- (Any.toString ((jindex keyArray (i))))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.commonSeps)).sPACE))
                Control.Monad.void (StringMaker.append stringBuffer columnName)
                Control.Monad.void (StringMaker.append stringBuffer (jget (this).eQUAL_QUOTE))
                columnValue <- newIORef =<< jpure ((javaCast (jio (HashMap.get updatedKeyValuePairs columnName)) :: String))
                if ((jget columnValue) == javaNull) then do
                    jset columnValue ((jget ((jget (this).base.base.base.stringUtil)).eMPTY_STRING))
                else do
                    assignedValue <- (Replace.all ((jio (Replace.new_2 (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE) (jget (this).eSCAPE_QUOTES)))) (jget columnValue))
                    jset columnValue (assignedValue)
                Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlRow.getValue this (jget columnValue))))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
                when (i < (size - 1)) $ do
                    Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.commonSeps)).cOMMA))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).wHERE))
            Control.Monad.void (StringMaker.append stringBuffer key)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).eQUAL_QUOTE))
            Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlRow.getValue this value)))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
            sqlStatement <- (StringMaker.toString stringBuffer)
            Control.Monad.void (AbSqlColumn.executeSQLStatement this sqlStatement)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).base.base.base.sUCCESS_SQL_STATEMENT) ++ sqlStatement) this (jget (this).mETHOD_UPDATE_WHERE))
        pure ()


-- throws Exception
updateWhere_j2 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> HashMap.HashMap -> IO (())
updateWhere_j2 object_ a1 a2 = jmethod object_ "updateWhere_2" (\() -> (updateWhere_j2_impl (javaCast object_ :: AbSqlRow))) () a1 a2

updateWhere_j2_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> HashMap.HashMap -> IO (())
updateWhere_j2_super object_ a1 a2 = (updateWhere_j2_impl (javaCast object_ :: AbSqlRow)) a1 a2

updateWhere_j2_impl :: AbSqlRow -> HashMap.HashMap -> HashMap.HashMap -> IO (())
updateWhere_j2_impl this whereKeyValuePairs updatedKeyValuePairs = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).uPDATE))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).sET))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ jconcatObject StringMaker.toString stringBuffer) this (jget this.mETHOD_UPDATE_WHERE) e)
            javaThrow (e)
            ) $ do
            keyArray <- (Set.toArray ((jio (HashMap.keySet updatedKeyValuePairs))))
            size <- jpure ((jlength keyArray))
            forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
                columnName <- (Any.toString ((jindex keyArray (i))))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.commonSeps)).sPACE))
                Control.Monad.void (StringMaker.append stringBuffer columnName)
                Control.Monad.void (StringMaker.append stringBuffer (jget (this).eQUAL_QUOTE))
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).cOLUMN_NAME_LABEL) ++ columnName) this (jget (this).mETHOD_UPDATE_WHERE))
                columnValue <- newIORef =<< jpure ((javaCast (jio (HashMap.get updatedKeyValuePairs columnName)) :: String))
                if ((jget columnValue) == javaNull) then do
                    jset columnValue ((jget ((jget (this).base.base.base.stringUtil)).eMPTY_STRING))
                else do
                    assignedValue <- (Replace.all ((jio (Replace.new_2 (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE) (jget (this).eSCAPE_QUOTES)))) (jget columnValue))
                    jset columnValue (assignedValue)
                Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlRow.getValue this (jget columnValue))))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
                when (i < (size - 1)) $ do
                    Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.commonSeps)).cOMMA))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).wHERE))
            set <- (HashMap.keySet whereKeyValuePairs)
            keyArray2 <- (Set.toArray set)
            size2 <- jpure ((jlength keyArray2))
            forM_ [0 .. size2 - 1] $ \i -> javaIteration (pure ()) $ do
                key <- jpure ((javaCast (jindex keyArray2 (i)) :: String))
                value <- jpure ((javaCast (jio (HashMap.get whereKeyValuePairs key)) :: String))
                do
                    Control.Monad.void (StringMaker.append stringBuffer key)
                    Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).eQUAL_QUOTE))
                    Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlRow.getValue this value)))
                    Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
                    when (i < (size2 - 1)) $ do
                        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).aND))
            sqlStatement <- (StringMaker.toString stringBuffer)
            Control.Monad.void (AbSqlColumn.executeSQLStatement this sqlStatement)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).base.base.base.sUCCESS_SQL_STATEMENT) ++ sqlStatement) this (jget (this).mETHOD_UPDATE_WHERE))
        pure ()

-- The Java overloads of updateWhere by their parameter count
class JArity_AbSqlRow_updateWhere f_ where
    updateWhere :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), a3 ~ (HashMap.HashMap), r_ ~ (())) => JArity_AbSqlRow_updateWhere (this_ -> a1 -> a2 -> a3 -> IO r_) where
    updateWhere = updateWhere_j3
instance (JavaObjectClass this_, a1 ~ (HashMap.HashMap), a2 ~ (HashMap.HashMap), r_ ~ (())) => JArity_AbSqlRow_updateWhere (this_ -> a1 -> a2 -> IO r_) where
    updateWhere = updateWhere_j2


deleteWhere_j2 :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
deleteWhere_j2 object_ a1 a2 = jmethod object_ "deleteWhere" (\() -> (deleteWhere_j2_impl (javaCast object_ :: AbSqlRow))) () a1 a2

deleteWhere_j2_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
deleteWhere_j2_super object_ a1 a2 = (deleteWhere_j2_impl (javaCast object_ :: AbSqlRow)) a1 a2

deleteWhere_j2_impl :: AbSqlRow -> String -> String -> IO (())
deleteWhere_j2_impl this key value = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).dELETE))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).fROM))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).wHERE))
        Control.Monad.void (StringMaker.append stringBuffer key)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).eQUAL_QUOTE))
        Control.Monad.void (StringMaker.append stringBuffer value)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ (jio (StringMaker.toString stringBuffer))) this (jget (this).mETHOD_DELETE_WHERE) e)
            ) $ do
            sqlStatement <- (StringMaker.toString stringBuffer)
            Control.Monad.void (AbSqlColumn.executeSQLStatement this sqlStatement)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).base.base.base.sUCCESS_SQL_STATEMENT) ++ sqlStatement) this (jget (this).mETHOD_DELETE_WHERE))
        pure ()


deleteWhere_j1 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
deleteWhere_j1 object_ a1 = jmethod object_ "deleteWhere_1" (\() -> (deleteWhere_j1_impl (javaCast object_ :: AbSqlRow))) () a1

deleteWhere_j1_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
deleteWhere_j1_super object_ a1 = (deleteWhere_j1_impl (javaCast object_ :: AbSqlRow)) a1

deleteWhere_j1_impl :: AbSqlRow -> HashMap.HashMap -> IO (())
deleteWhere_j1_impl this keysAndValues = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).dELETE))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).fROM))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).wHERE))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ (jio (StringMaker.toString stringBuffer))) this (jget (this).mETHOD_DELETE_WHERE) e)
            ) $ do
            set <- (HashMap.keySet keysAndValues)
            keyArray <- (Set.toArray set)
            size <- jpure ((jlength keyArray))
            forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
                key <- jpure ((javaCast (jindex keyArray (i)) :: String))
                value <- (jnewString (javaCast (jio (HashMap.get keysAndValues key)) :: String))
                Control.Monad.void (StringMaker.append stringBuffer key)
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).eQUAL_QUOTE))
                Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlRow.getValue this value)))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
                when (i < (size - 1)) $ do
                    Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).aND))
            sqlStatement <- (StringMaker.toString stringBuffer)
            Control.Monad.void (AbSqlColumn.executeSQLStatement this sqlStatement)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).base.base.base.sUCCESS_SQL_STATEMENT) ++ sqlStatement) this (jget (this).mETHOD_DELETE_WHERE))
        pure ()

-- The Java overloads of deleteWhere by their parameter count
class JArity_AbSqlRow_deleteWhere f_ where
    deleteWhere :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), r_ ~ (())) => JArity_AbSqlRow_deleteWhere (this_ -> a1 -> a2 -> IO r_) where
    deleteWhere = deleteWhere_j2
instance (JavaObjectClass this_, a1 ~ (HashMap.HashMap), r_ ~ (())) => JArity_AbSqlRow_deleteWhere (this_ -> a1 -> IO r_) where
    deleteWhere = deleteWhere_j1


insert :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert object_ a1 = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: AbSqlRow))) () a1

insert_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert_super object_ a1 = (insert_impl (javaCast object_ :: AbSqlRow)) a1

insert_impl :: AbSqlRow -> BasicArrayList.BasicArrayList -> IO (())
insert_impl this values = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).iNSERT_INTO))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).vALUES))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ (jio (StringMaker.toString stringBuffer))) this (jget this.base.base.base.iNSERT) e)
            ) $ do
            forM_ [0 .. ((jio (BasicArrayList.size values)) - 1) - 1] $ \i -> javaIteration (pure ()) $ do
                value <- newIORef =<< (AbSqlRow.getValue this (javaCast (jio (BasicArrayList.get values i)) :: String))
                assignedValue <- (Replace.all ((jio (Replace.new_2 (jget ((jget (this).base.base.base.sqlStrings)).eSCAPE) (jget ((jget (this).base.base.base.sqlStrings)).dOUBLE_ESCAPE)))) (jget value))
                jset value (assignedValue)
                Control.Monad.void (StringMaker.append stringBuffer (jget value))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).sINGLE_QUOTE_COMMA_SEP))
            value <- newIORef =<< (AbSqlRow.getValue this (javaCast (jio (BasicArrayList.get values ((jio (BasicArrayList.size values)) - 1))) :: String))
            assignedValue <- (Replace.all ((jio (Replace.new_2 (jget ((jget (this).base.base.base.sqlStrings)).eSCAPE) (jget ((jget (this).base.base.base.sqlStrings)).dOUBLE_ESCAPE)))) (jget value))
            jset value (assignedValue)
            Control.Monad.void (StringMaker.append stringBuffer (jget value))
            Control.Monad.void (StringMaker.append stringBuffer (jget (this).iNSERT_END))
            sqlStatement <- (StringMaker.toString stringBuffer)
            Control.Monad.void (AbSqlColumn.executeSQLStatement this sqlStatement)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).base.base.base.sUCCESS_SQL_STATEMENT) ++ sqlStatement) this (jget (this).base.base.base.iNSERT))
        pure ()


getRow :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (HashMap.HashMap)
getRow object_ a1 = jmethod object_ "getRow" (\() -> (getRow_impl (javaCast object_ :: AbSqlRow))) () a1

getRow_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (HashMap.HashMap)
getRow_super object_ a1 = (getRow_impl (javaCast object_ :: AbSqlRow)) a1

getRow_impl :: AbSqlRow -> HashMap.HashMap -> IO (HashMap.HashMap)
getRow_impl this keysAndValues = do
    javaCatchReturn $ do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).sELECT_ALL_FROM))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).wHERE))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ jconcatObject StringMaker.toString stringBuffer) this (jget (this).mETHOD_GET_ROW) e)
            javaReturn ((javaNull :: HashMap.HashMap))
            ) $ do
            result <- newIORef =<< jpure (javaNull)
            set <- (HashMap.keySet keysAndValues)
            keyArray <- (Set.toArray set)
            size <- jpure ((jlength keyArray))
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                key <- jpure ((javaCast (jindex keyArray (index)) :: String))
                value <- (jnewString (javaCast (jio (HashMap.get keysAndValues key)) :: String))
                Control.Monad.void (StringMaker.append stringBuffer key)
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).eQUAL_QUOTE))
                Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlRow.getValue this value)))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
                when (index < (size - 1)) $ do
                    Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).aND))
            sqlStatement <- (StringMaker.toString stringBuffer)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget ((jget (this).base.base.base.sqlStrings)).sQL_STATEMENT_LABEL) ++ sqlStatement) this (jget (this).mETHOD_GET_ROW))
            rset <- (AbSqlColumn.executeSQLStatement this sqlStatement)
            resultSetMetaData <- (ResultSet.getMetaData rset)
            fix $ \loop -> pure () >>= \() -> when (jio (ResultSet.next rset)) $ javaIteration (loop) $ do
                assignedValue <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jget (this).base.base.base.stdUtil))))
                jset result (assignedValue)
                columnCount <- (ResultSetMetaData.getColumnCount resultSetMetaData)
                forM_ [1 .. columnCount] $ \index -> javaIteration (pure ()) $ do
                    columnName <- (ResultSetMetaData.getColumnName resultSetMetaData index)
                    field <- (ResultSet.getString rset columnName)
                    Control.Monad.void (HashMap.put ((jget result)) columnName field)
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).rOW_VALUE_LABEL) ++ (jio (HashMap.toString ((jget result))))) this (jget (this).mETHOD_GET_ROW))
                javaReturn ((jget result))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget (this).nO_RESULTS_IN_RESULT_SET) this (jget (this).mETHOD_GET_ROW))
            javaReturn ((javaNull :: HashMap.HashMap))


getRows_j1 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (BasicArrayList.BasicArrayList)
getRows_j1 object_ a1 = jmethod object_ "getRows" (\() -> (getRows_j1_impl (javaCast object_ :: AbSqlRow))) () a1

getRows_j1_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (BasicArrayList.BasicArrayList)
getRows_j1_super object_ a1 = (getRows_j1_impl (javaCast object_ :: AbSqlRow)) a1

getRows_j1_impl :: AbSqlRow -> HashMap.HashMap -> IO (BasicArrayList.BasicArrayList)
getRows_j1_impl this keysAndValues = do
        (AbSqlRow.getRows_j2 this keysAndValues (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))


getRows_j2 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> String -> IO (BasicArrayList.BasicArrayList)
getRows_j2 object_ a1 a2 = jmethod object_ "getRows_2" (\() -> (getRows_j2_impl (javaCast object_ :: AbSqlRow))) () a1 a2

getRows_j2_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> String -> IO (BasicArrayList.BasicArrayList)
getRows_j2_super object_ a1 a2 = (getRows_j2_impl (javaCast object_ :: AbSqlRow)) a1 a2

getRows_j2_impl :: AbSqlRow -> HashMap.HashMap -> String -> IO (BasicArrayList.BasicArrayList)
getRows_j2_impl this keysAndValues more = do
    javaCatchReturn $ do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).sELECT_ALL_FROM))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).wHERE))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ jconcatObject StringMaker.toString stringBuffer) this (jget (this).mETHOD_GET_ROWS) e)
            javaReturn ((javaNull :: BasicArrayList.BasicArrayList))
            ) $ do
            rows <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            set <- (HashMap.keySet keysAndValues)
            keyArray <- (Set.toArray set)
            size <- jpure ((jlength keyArray))
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                key <- jpure ((javaCast (jindex keyArray (index)) :: String))
                value <- (jnewString (javaCast (jio (HashMap.get keysAndValues key)) :: String))
                Control.Monad.void (StringMaker.append stringBuffer key)
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).eQUAL_QUOTE))
                Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlRow.getValue this value)))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
                when (index < (size - 1)) $ do
                    Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).aND))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget ((jget (this).base.base.base.sqlStrings)).sQL_STATEMENT_LABEL) ++ jconcatObject StringMaker.toString stringBuffer) this (jget (this).mETHOD_GET_ROWS))
            Control.Monad.void (StringMaker.append stringBuffer more)
            sqlStatement <- (StringMaker.toString stringBuffer)
            rset <- (AbSqlColumn.executeSQLStatement this sqlStatement)
            resultSetMetaData <- (ResultSet.getMetaData rset)
            fix $ \loop -> pure () >>= \() -> when (jio (ResultSet.next rset)) $ javaIteration (loop) $ do
                result <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jget (this).base.base.base.stdUtil))))
                columnCount <- (ResultSetMetaData.getColumnCount resultSetMetaData)
                forM_ [1 .. columnCount] $ \index -> javaIteration (pure ()) $ do
                    columnName <- (ResultSetMetaData.getColumnName resultSetMetaData index)
                    field <- (ResultSet.getString rset columnName)
                    Control.Monad.void (HashMap.put result columnName field)
                resultAsString <- (HashMap.toString result)
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).gET_ROW) ++ resultAsString) this (jget (this).mETHOD_GET_ROWS))
                Control.Monad.void (BasicArrayList.add rows result)
            javaReturn (rows)

-- The Java overloads of getRows by their parameter count
class JArity_AbSqlRow_getRows f_ where
    getRows :: f_
instance (JavaObjectClass this_, a1 ~ (HashMap.HashMap), r_ ~ (BasicArrayList.BasicArrayList)) => JArity_AbSqlRow_getRows (this_ -> a1 -> IO r_) where
    getRows = getRows_j1
instance (JavaObjectClass this_, a1 ~ (HashMap.HashMap), a2 ~ (String), r_ ~ (BasicArrayList.BasicArrayList)) => JArity_AbSqlRow_getRows (this_ -> a1 -> a2 -> IO r_) where
    getRows = getRows_j2


getAllRows :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getAllRows object_ = jmethod object_ "getAllRows" (\() -> (getAllRows_impl (javaCast object_ :: AbSqlRow))) ()

getAllRows_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getAllRows_super object_ = (getAllRows_impl (javaCast object_ :: AbSqlRow))

getAllRows_impl :: AbSqlRow -> IO (BasicArrayList.BasicArrayList)
getAllRows_impl this = do
    javaCatchReturn $ do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).sELECT_ALL_FROM))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ jconcatObject StringMaker.toString stringBuffer) this (jget (this).mETHOD_GET_ALL_ROWS) e)
            javaReturn ((javaNull :: BasicArrayList.BasicArrayList))
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget ((jget (this).base.base.base.sqlStrings)).sQL_STATEMENT_LABEL) ++ jconcatObject StringMaker.toString stringBuffer) this (jget (this).mETHOD_GET_ALL_ROWS))
            rows <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            sqlStatement <- (StringMaker.toString stringBuffer)
            rset <- (AbSqlColumn.executeSQLStatement this sqlStatement)
            resultSetMetaData <- (ResultSet.getMetaData rset)
            fix $ \loop -> pure () >>= \() -> when (jio (ResultSet.next rset)) $ javaIteration (loop) $ do
                result <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jget (this).base.base.base.stdUtil))))
                columnCount <- (ResultSetMetaData.getColumnCount resultSetMetaData)
                forM_ [1 .. columnCount] $ \index -> javaIteration (pure ()) $ do
                    columnName <- (ResultSetMetaData.getColumnName resultSetMetaData index)
                    field <- (ResultSet.getString rset columnName)
                    Control.Monad.void (HashMap.put result columnName field)
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).rOW_VALUES_LABEL) ++ (jio (HashMap.toString result))) this (jget (this).mETHOD_GET_ALL_ROWS))
                Control.Monad.void (BasicArrayList.add rows result)
            javaReturn (rows)


getRowsWhereBetween_j4 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> String -> String -> String -> IO (BasicArrayList.BasicArrayList)
getRowsWhereBetween_j4 object_ a1 a2 a3 a4 = jmethod object_ "getRowsWhereBetween" (\() -> (getRowsWhereBetween_j4_impl (javaCast object_ :: AbSqlRow))) () a1 a2 a3 a4

getRowsWhereBetween_j4_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> String -> String -> String -> IO (BasicArrayList.BasicArrayList)
getRowsWhereBetween_j4_super object_ a1 a2 a3 a4 = (getRowsWhereBetween_j4_impl (javaCast object_ :: AbSqlRow)) a1 a2 a3 a4

getRowsWhereBetween_j4_impl :: AbSqlRow -> HashMap.HashMap -> String -> String -> String -> IO (BasicArrayList.BasicArrayList)
getRowsWhereBetween_j4_impl this whereKeyValuePairs betweenColumn smallest largest = do
    javaCatchReturn $ do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).sELECT_ALL_FROM))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ jconcatObject StringMaker.toString stringBuffer) this (jget this.mETHOD_GET_ROWS_WHERE_BETWEEN) e)
            javaReturn ((javaNull :: BasicArrayList.BasicArrayList))
            ) $ do
            rows <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).wHERE))
            set <- (HashMap.keySet whereKeyValuePairs)
            key <- newIORef =<< jpure ("")
            value <- newIORef =<< jpure ("")
            keyArray <- (Set.toArray set)
            size <- jpure ((jlength keyArray))
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                jset key ((javaCast (jindex keyArray (index)) :: String))
                jset value ((javaCast (jio (HashMap.get whereKeyValuePairs (jget key))) :: String))
                Control.Monad.void (StringMaker.append stringBuffer (jget key))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).eQUAL_QUOTE))
                Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlRow.getValue this (jget value))))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).aND))
            Control.Monad.void (StringMaker.append stringBuffer betweenColumn)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).mORE_THAN_QUOTE))
            Control.Monad.void (StringMaker.append stringBuffer smallest)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).aND))
            Control.Monad.void (StringMaker.append stringBuffer betweenColumn)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).lESS_THAN_QUOTE))
            Control.Monad.void (StringMaker.append stringBuffer largest)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
            sqlStatement <- (StringMaker.toString stringBuffer)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget ((jget (this).base.base.base.sqlStrings)).sQL_STATEMENT_LABEL) ++ sqlStatement) this (jget (this).mETHOD_GET_ROWS_WHERE_BETWEEN))
            rset <- (AbSqlColumn.executeSQLStatement this sqlStatement)
            resultSetMetaData <- (ResultSet.getMetaData rset)
            result <- newIORef =<< jpure (javaNull)
            columnNames <- newIORef =<< jpure (javaNull)
            columnCount <- newIORef =<< jpure (0 :: Int)
            columnName <- newIORef =<< jpure ("")
            field <- newIORef =<< jpure ("")
            fix $ \loop -> pure () >>= \() -> when (jio (ResultSet.next rset)) $ javaIteration (loop) $ do
                assignedValue <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jget (this).base.base.base.stdUtil))))
                jset result (assignedValue)
                assignedValue <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
                jset columnNames (assignedValue)
                assignedValue <- (ResultSetMetaData.getColumnCount resultSetMetaData)
                jset columnCount (assignedValue)
                forM_ [1 .. (jget columnCount)] $ \index -> javaIteration (pure ()) $ do
                    assignedValue <- (ResultSetMetaData.getColumnName resultSetMetaData index)
                    jset columnName (assignedValue)
                    assignedValue <- (ResultSet.getString rset (jget columnName))
                    jset field (assignedValue)
                    Control.Monad.void (HashMap.put ((jget result)) (jget columnName) (jget field))
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).rOW_VALUE_LABEL) ++ (jio (HashMap.toString ((jget result))))) this (jget (this).mETHOD_GET_ROWS_WHERE_BETWEEN))
                Control.Monad.void (BasicArrayList.add rows (jget result))
            javaReturn (rows)


getRowsWhereBetween_j3 :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (BasicArrayList.BasicArrayList)
getRowsWhereBetween_j3 object_ a1 a2 a3 = jmethod object_ "getRowsWhereBetween_3" (\() -> (getRowsWhereBetween_j3_impl (javaCast object_ :: AbSqlRow))) () a1 a2 a3

getRowsWhereBetween_j3_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (BasicArrayList.BasicArrayList)
getRowsWhereBetween_j3_super object_ a1 a2 a3 = (getRowsWhereBetween_j3_impl (javaCast object_ :: AbSqlRow)) a1 a2 a3

getRowsWhereBetween_j3_impl :: AbSqlRow -> String -> String -> String -> IO (BasicArrayList.BasicArrayList)
getRowsWhereBetween_j3_impl this betweenColumn smallest largest = do
    javaCatchReturn $ do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).sELECT_ALL_FROM))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlColumn.getTableName this)))
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).base.base.base.fAILED_SQL_STATEMENT) ++ jconcatObject StringMaker.toString stringBuffer) this (jget this.mETHOD_GET_ROWS_WHERE_BETWEEN) e)
            javaReturn ((javaNull :: BasicArrayList.BasicArrayList))
            ) $ do
            rows <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).wHERE))
            Control.Monad.void (StringMaker.append stringBuffer betweenColumn)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).mORE_THAN_QUOTE))
            Control.Monad.void (StringMaker.append stringBuffer smallest)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).aND))
            Control.Monad.void (StringMaker.append stringBuffer betweenColumn)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).lESS_THAN_QUOTE))
            Control.Monad.void (StringMaker.append stringBuffer largest)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).base.base.base.sqlStrings)).cLOSE_QUOTE))
            sqlStatement <- (StringMaker.toString stringBuffer)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget ((jget (this).base.base.base.sqlStrings)).sQL_STATEMENT_LABEL) ++ sqlStatement) this (jget (this).mETHOD_GET_ROWS_WHERE_BETWEEN))
            rset <- (AbSqlColumn.executeSQLStatement this sqlStatement)
            resultSetMetaData <- (ResultSet.getMetaData rset)
            columnName <- newIORef =<< jpure ("")
            field <- newIORef =<< jpure ("")
            result <- newIORef =<< jpure (javaNull)
            columnNames <- newIORef =<< jpure (javaNull)
            columnCount <- newIORef =<< jpure (0 :: Int)
            fix $ \loop -> pure () >>= \() -> when (jio (ResultSet.next rset)) $ javaIteration (loop) $ do
                assignedValue <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jget (this).base.base.base.stdUtil))))
                jset result (assignedValue)
                assignedValue <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
                jset columnNames (assignedValue)
                assignedValue <- (ResultSetMetaData.getColumnCount resultSetMetaData)
                jset columnCount (assignedValue)
                forM_ [1 .. (jget columnCount)] $ \index -> javaIteration (pure ()) $ do
                    assignedValue <- (ResultSetMetaData.getColumnName resultSetMetaData index)
                    jset columnName (assignedValue)
                    assignedValue <- (ResultSet.getString rset (jget columnName))
                    jset field (assignedValue)
                    Control.Monad.void (HashMap.put ((jget result)) (jget columnName) (jget field))
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).rOW_VALUE_LABEL) ++ (jio (HashMap.toString ((jget result))))) this (jget (this).mETHOD_GET_ROWS_WHERE_BETWEEN))
                Control.Monad.void (BasicArrayList.add rows (jget result))
            javaReturn (rows)

-- The Java overloads of getRowsWhereBetween by their parameter count
class JArity_AbSqlRow_getRowsWhereBetween f_ where
    getRowsWhereBetween :: f_
instance (JavaObjectClass this_, a1 ~ (HashMap.HashMap), a2 ~ (String), a3 ~ (String), a4 ~ (String), r_ ~ (BasicArrayList.BasicArrayList)) => JArity_AbSqlRow_getRowsWhereBetween (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    getRowsWhereBetween = getRowsWhereBetween_j4
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), a3 ~ (String), r_ ~ (BasicArrayList.BasicArrayList)) => JArity_AbSqlRow_getRowsWhereBetween (this_ -> a1 -> a2 -> a3 -> IO r_) where
    getRowsWhereBetween = getRowsWhereBetween_j3


