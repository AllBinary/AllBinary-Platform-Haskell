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
module AbSqlTableUtil where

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
import qualified SqlStrings -- same package or java.lang
import qualified StringBuilder -- same package or java.lang
import qualified AbSqlTable -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified ResultSet -- java.sql.ResultSet
import qualified ResultSetMetaData -- java.sql.ResultSetMetaData
import qualified Calendar -- java.util.Calendar
import qualified Portion -- org.allbinary.business.installer.Portion
import qualified AbFileOutputStream -- org.allbinary.logic.io.AbFileOutputStream
import qualified BufferedLineReader -- org.allbinary.logic.io.BufferedLineReader
import qualified StreamUtil -- org.allbinary.logic.io.StreamUtil
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified FileUtil -- org.allbinary.logic.io.file.FileUtil
import qualified Directory -- org.allbinary.logic.io.file.directory.Directory
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified AbPathData -- org.allbinary.logic.io.path.AbPathData
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified PATH_GLOBALS -- org.allbinary.globals.PATH_GLOBALS
import qualified OutputStream -- java.io.OutputStream
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data AbSqlTableUtil = AbSqlTableUtil
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , eXTENSION :: IORef (String)
    , eND :: IORef (String)
    , sAVING_BACKUP_PATH :: IORef (String)
    , fILE_LABEL :: IORef (String)
    , mETHOD_RESTORE_TABLE :: IORef (String)
    , mETHOD_BACKUP_TABLE :: IORef (String)
    , mETHOD_BACKUP_FILE :: IORef (String)
    , mETHOD_GET_OUTPUT_STREAM :: IORef (String)
    , tABLE_CREATION_SUCCESS :: IORef (String)
    , dROPPED_SUCCESS :: IORef (String)
    , sAVING :: IORef (String)
    , aPPENDING :: IORef (String)
    , tABLE_LABEL :: IORef (String)
    , bACKUP_SUCCESS :: IORef (String)
    , eRROR_CREATING :: IORef (String)
    , tOTAL_LABEL :: IORef (String)
    , sECTION_LABEL :: IORef (String)
    , dASH :: IORef (String)
    , pORTION_RESTORED :: IORef (String)
    , specialCharArray :: IORef (JavaArray (Char))
    , nEW_LINE :: IORef (String)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , commonSeps :: IORef (CommonSeps.CommonSeps)
    , sqlStrings :: IORef (SqlStrings.SqlStrings)
    }

instance JavaNull AbSqlTableUtil where
    javaNull = javaNullRecord "AbSqlTableUtil"

instance JavaEquals AbSqlTableUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AbSqlTableUtil where
    (==) = jrecordEquals

instance JavaObjectClass AbSqlTableUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.sql.AbSqlTableUtil"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AbSqlTableUtil a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eXTENSION" AbSqlTableUtil a where
    jfieldOf object = object.eXTENSION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eND" AbSqlTableUtil a where
    jfieldOf object = object.eND

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sAVING_BACKUP_PATH" AbSqlTableUtil a where
    jfieldOf object = object.sAVING_BACKUP_PATH

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fILE_LABEL" AbSqlTableUtil a where
    jfieldOf object = object.fILE_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_RESTORE_TABLE" AbSqlTableUtil a where
    jfieldOf object = object.mETHOD_RESTORE_TABLE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_BACKUP_TABLE" AbSqlTableUtil a where
    jfieldOf object = object.mETHOD_BACKUP_TABLE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_BACKUP_FILE" AbSqlTableUtil a where
    jfieldOf object = object.mETHOD_BACKUP_FILE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_GET_OUTPUT_STREAM" AbSqlTableUtil a where
    jfieldOf object = object.mETHOD_GET_OUTPUT_STREAM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tABLE_CREATION_SUCCESS" AbSqlTableUtil a where
    jfieldOf object = object.tABLE_CREATION_SUCCESS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dROPPED_SUCCESS" AbSqlTableUtil a where
    jfieldOf object = object.dROPPED_SUCCESS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sAVING" AbSqlTableUtil a where
    jfieldOf object = object.sAVING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aPPENDING" AbSqlTableUtil a where
    jfieldOf object = object.aPPENDING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tABLE_LABEL" AbSqlTableUtil a where
    jfieldOf object = object.tABLE_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bACKUP_SUCCESS" AbSqlTableUtil a where
    jfieldOf object = object.bACKUP_SUCCESS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eRROR_CREATING" AbSqlTableUtil a where
    jfieldOf object = object.eRROR_CREATING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tOTAL_LABEL" AbSqlTableUtil a where
    jfieldOf object = object.tOTAL_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sECTION_LABEL" AbSqlTableUtil a where
    jfieldOf object = object.sECTION_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dASH" AbSqlTableUtil a where
    jfieldOf object = object.dASH

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pORTION_RESTORED" AbSqlTableUtil a where
    jfieldOf object = object.pORTION_RESTORED

instance (a ~ (JavaArray (Char))) => JavaFieldOf.JFieldOf "specialCharArray" AbSqlTableUtil a where
    jfieldOf object = object.specialCharArray

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nEW_LINE" AbSqlTableUtil a where
    jfieldOf object = object.nEW_LINE

instance (a ~ (StringUtil.StringUtil)) => JavaFieldOf.JFieldOf "stringUtil" AbSqlTableUtil a where
    jfieldOf object = object.stringUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" AbSqlTableUtil a where
    jfieldOf object = object.commonStrings

instance (a ~ (CommonSeps.CommonSeps)) => JavaFieldOf.JFieldOf "commonSeps" AbSqlTableUtil a where
    jfieldOf object = object.commonSeps

instance (a ~ (SqlStrings.SqlStrings)) => JavaFieldOf.JFieldOf "sqlStrings" AbSqlTableUtil a where
    jfieldOf object = object.sqlStrings

instance_ :: AbSqlTableUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AbSqlTableUtil
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    eXTENSION <- newIORef ""
    eND <- newIORef ""
    sAVING_BACKUP_PATH <- newIORef ""
    fILE_LABEL <- newIORef ""
    mETHOD_RESTORE_TABLE <- newIORef ""
    mETHOD_BACKUP_TABLE <- newIORef ""
    mETHOD_BACKUP_FILE <- newIORef ""
    mETHOD_GET_OUTPUT_STREAM <- newIORef ""
    tABLE_CREATION_SUCCESS <- newIORef ""
    dROPPED_SUCCESS <- newIORef ""
    sAVING <- newIORef ""
    aPPENDING <- newIORef ""
    tABLE_LABEL <- newIORef ""
    bACKUP_SUCCESS <- newIORef ""
    eRROR_CREATING <- newIORef ""
    tOTAL_LABEL <- newIORef ""
    sECTION_LABEL <- newIORef ""
    dASH <- newIORef ""
    pORTION_RESTORED <- newIORef ""
    specialCharArray <- newIORef javaNull
    nEW_LINE <- newIORef ""
    stringUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    commonSeps <- newIORef javaNull
    sqlStrings <- newIORef javaNull
    let this = AbSqlTableUtil header_ logUtil eXTENSION eND sAVING_BACKUP_PATH fILE_LABEL mETHOD_RESTORE_TABLE mETHOD_BACKUP_TABLE mETHOD_BACKUP_FILE mETHOD_GET_OUTPUT_STREAM tABLE_CREATION_SUCCESS dROPPED_SUCCESS sAVING aPPENDING tABLE_LABEL bACKUP_SUCCESS eRROR_CREATING tOTAL_LABEL sECTION_LABEL dASH pORTION_RESTORED specialCharArray nEW_LINE stringUtil commonStrings commonSeps sqlStrings
    jregisterLevel header_ this
    jregisterMethod header_ "getOutputStream" (\() -> getOutputStream_impl this)
    jregisterMethod header_ "backupFile" (\() -> backupFile_impl this)
    jregisterMethod header_ "convertNewLines" (\() -> convertNewLines_impl this)
    jregisterMethod header_ "backupTable" (\() -> backupTable_impl this)
    jregisterMethod header_ "restoreTable" (\() -> restoreTable_impl this)
    pure this

initFields_ :: AbSqlTableUtil -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.eXTENSION (".adb")
    jset this.eND ("')\n")
    jset this.sAVING_BACKUP_PATH ("Saving Backup: Path: ")
    jset this.fILE_LABEL (" File: ")
    jset this.mETHOD_RESTORE_TABLE ("restoreTable()")
    jset this.mETHOD_BACKUP_TABLE ("backupTable()")
    jset this.mETHOD_BACKUP_FILE ("backupFile()")
    jset this.mETHOD_GET_OUTPUT_STREAM ("getOutputStream()")
    jset this.tABLE_CREATION_SUCCESS ("Table Creation Successful: ")
    jset this.dROPPED_SUCCESS (" Dropped Successfully")
    jset this.sAVING ("Saving: ")
    jset this.aPPENDING ("Appending: ")
    jset this.tABLE_LABEL ("Table: ")
    jset this.bACKUP_SUCCESS (" Backup Success")
    jset this.eRROR_CREATING ("Error Creating: ")
    jset this.tOTAL_LABEL (" Total: ")
    jset this.sECTION_LABEL (" Section: ")
    jset this.dASH (" - ")
    jset this.pORTION_RESTORED (" Portion Restored")
    jset this.specialCharArray ((jarrayFromList ['\n', '\f', '\r'] :: JavaArray Char))
    jset this.nEW_LINE ("\\n")
    jset this.stringUtil =<< (StringUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.commonSeps =<< (CommonSeps.getInstance)
    jset this.sqlStrings =<< (SqlStrings.getInstance)
    pure ()

new_ :: IO AbSqlTableUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AbSqlTableUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (AbSqlTableUtil)
getInstance = do
        jpure (AbSqlTableUtil.instance_)


getOutputStream :: (JavaObjectClass this_) => this_ -> String -> String -> IO (OutputStream.OutputStream)
getOutputStream object_ a1 a2 = jmethod object_ "getOutputStream" (\() -> (getOutputStream_impl (javaCast object_ :: AbSqlTableUtil))) () a1 a2

getOutputStream_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (OutputStream.OutputStream)
getOutputStream_super object_ a1 a2 = (getOutputStream_impl (javaCast object_ :: AbSqlTableUtil)) a1 a2

getOutputStream_impl :: AbSqlTableUtil -> String -> String -> IO (OutputStream.OutputStream)
getOutputStream_impl this backupPath tableName = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Create File" this (jget (this).mETHOD_GET_OUTPUT_STREAM) e)
            javaReturn ((javaNull :: OutputStream.OutputStream))
            ) $ do
            fileName <- jpure ((tableName ++ (jget (this).eXTENSION)))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).sAVING) ++ tableName) this (jget (this).mETHOD_GET_OUTPUT_STREAM))
            backupFilePath <- (AbPath.new_2 backupPath fileName)
            backupFile <- (AbFile.createAbFile backupFilePath)
            when (jio (AbFile.exists backupFile)) $ do
                Control.Monad.void (AbSqlTableUtil.backupFile this backupFilePath backupPath tableName)
                Control.Monad.void (AbFile.delete backupFile)
            Control.Monad.void (AbFile.createNewFile backupFile)
            outputStream <- (fmap (\value_ -> javaCast value_ :: OutputStream.OutputStream) (AbFileOutputStream.new_1 backupFile))
            javaReturn (outputStream)


backupFile :: (JavaObjectClass this_) => this_ -> AbPath.AbPath -> String -> String -> IO (Bool)
backupFile object_ a1 a2 a3 = jmethod object_ "backupFile" (\() -> (backupFile_impl (javaCast object_ :: AbSqlTableUtil))) () a1 a2 a3

backupFile_super :: (JavaObjectClass this_) => this_ -> AbPath.AbPath -> String -> String -> IO (Bool)
backupFile_super object_ a1 a2 a3 = (backupFile_impl (javaCast object_ :: AbSqlTableUtil)) a1 a2 a3

backupFile_impl :: AbSqlTableUtil -> AbPath.AbPath -> String -> String -> IO (Bool)
backupFile_impl this path backupPath tableName = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget (this).mETHOD_BACKUP_FILE) e)
            javaReturn (False :: Bool)
            ) $ do
            calendar <- (Calendar.getInstance)
            timeLong <- jpure ((Prelude.fromIntegral ((jio (Calendar.getTimeInMillis calendar))) :: Int64))
            time <- jpure ((javaToString timeLong))
            stringBuffer <- (StringMaker.new_)
            fileName <- jpure ((tableName ++ (jget (this).eXTENSION)))
            Control.Monad.void (StringMaker.append stringBuffer backupPath)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (AbPathData.getInstance))).sEPARATOR))
            Control.Monad.void (StringMaker.append stringBuffer time)
            backupAbPath <- (AbPath.new_1 (jio (StringMaker.toString stringBuffer)))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
                Control.Monad.void (StringMaker.append stringBuffer (jget (this).sAVING_BACKUP_PATH))
                Control.Monad.void (StringMaker.append stringBuffer (jio (AbPath.toFileSystemString backupAbPath)))
                Control.Monad.void (StringMaker.append stringBuffer (jget (this).fILE_LABEL))
                Control.Monad.void (StringMaker.append stringBuffer fileName)
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuffer)) this (jget (this).mETHOD_BACKUP_FILE))
            Control.Monad.void (Directory.create backupAbPath)
            backupFileBak <- (AbFile.createAbFile (jio (AbPath.toFileSystemString backupAbPath)))
            Control.Monad.void (AbFile.createNewFile backupFileBak)
            Control.Monad.void (FileUtil.copy ((jio (FileUtil.getInstance))) path backupAbPath)
            javaReturn (True :: Bool)


convertNewLines :: (JavaObjectClass this_) => this_ -> String -> IO (String)
convertNewLines object_ a1 = jmethod object_ "convertNewLines" (\() -> (convertNewLines_impl (javaCast object_ :: AbSqlTableUtil))) () a1

convertNewLines_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
convertNewLines_super object_ a1 = (convertNewLines_impl (javaCast object_ :: AbSqlTableUtil)) a1

convertNewLines_impl :: AbSqlTableUtil -> String -> IO (String)
convertNewLines_impl this value = do
        stringBuffer <- (StringMaker.new_)
        index <- newIORef =<< jpure (0 :: Int)
        lastIndex <- newIORef =<< jpure (0 :: Int)
        Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> when ((jget index) < (Prelude.length value)) $ javaIteration (loop) $ do
            jset index ((jstringIndexOf value (jindex ((jget this.specialCharArray)) (0)) (jget lastIndex)))
            if ((jget index) /= (Prelude.negate 1)) then do
                nextLine <- jpure ((Prelude.take ((((jget index) - 1)) - ((jget lastIndex))) (Prelude.drop ((jget lastIndex)) value)))
                Control.Monad.void (StringMaker.append stringBuffer nextLine)
                Control.Monad.void (StringMaker.append stringBuffer (jget (this).nEW_LINE))
                jset lastIndex (((jget index) + 1))
            else do
                throwIO JavaBreak
        when ((jget lastIndex) < (Prelude.length value)) $ do
            Control.Monad.void (StringMaker.append stringBuffer (Prelude.take (((Prelude.length value)) - ((jget lastIndex))) (Prelude.drop ((jget lastIndex)) value)))
        (StringMaker.toString stringBuffer)


backupTable :: (JavaObjectClass this_) => this_ -> AbSqlTable.AbSqlTable -> IO (String)
backupTable object_ a1 = jmethod object_ "backupTable" (\() -> (backupTable_impl (javaCast object_ :: AbSqlTableUtil))) () a1

backupTable_super :: (JavaObjectClass this_) => this_ -> AbSqlTable.AbSqlTable -> IO (String)
backupTable_super object_ a1 = (backupTable_impl (javaCast object_ :: AbSqlTableUtil)) a1

backupTable_impl :: AbSqlTableUtil -> AbSqlTable.AbSqlTable -> IO (String)
backupTable_impl this abSqlTable = do
    javaCatchReturn $ do
        tableName <- (AbSqlTable.getTableName abSqlTable)
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Backup Table Failed\nSQL Statement" this (jget (this).mETHOD_BACKUP_TABLE) e)
            javaReturn ((((jget (this).tABLE_LABEL) ++ tableName) ++ " Backup Failed"))
            ) $ do
            count <- jpure (0)
            sqlStatement <- jpure (((jget ((jget (this).sqlStrings)).sELECT_ALL_FROM) ++ tableName))
            path <- jpure (((jio (URLGLOBALS.getMainPath)) ++ (jget ((jio (PATH_GLOBALS.getInstance))).bACKUP_PATH)))
            when (Prelude.not (jio (Directory.create (jio (AbPath.new_1 path))))) $ do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget this.eRROR_CREATING) ++ path) this (jget (this).mETHOD_BACKUP_TABLE))
            rset <- (AbSqlTable.executeSQLStatement abSqlTable sqlStatement)
            rsmd <- (ResultSet.getMetaData rset)
            colNum <- (ResultSetMetaData.getColumnCount rsmd)
            qUERY_START <- (StringBuilder.toString ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.new_))) (jget ((jget (this).sqlStrings)).iNSERT_INTO)))) tableName))) (jget ((jget (this).sqlStrings)).vALUES)))))
            stringBuffer <- (StringMaker.new_)
            outputStream <- (AbSqlTableUtil.getOutputStream this path tableName)
            fix $ \loop -> pure () >>= \() -> when (jio (ResultSet.next rset)) $ javaIteration (loop) $ do
                Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
                Control.Monad.void (StringMaker.append stringBuffer qUERY_START)
                forM_ [1 .. colNum - 1] $ \i -> javaIteration (pure ()) $ do
                    value <- (ResultSet.getString rset i)
                    Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlTableUtil.convertNewLines this value)))
                    Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).sqlStrings)).sINGLE_QUOTE_COMMA_SEP))
                Control.Monad.void (StringMaker.append stringBuffer (jio (ResultSet.getString rset colNum)))
                Control.Monad.void (StringMaker.append stringBuffer (jget (this).eND))
                sqlStatementLine <- (StringMaker.toString stringBuffer)
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).aPPENDING) ++ sqlStatementLine) this (jget (this).mETHOD_BACKUP_TABLE))
                Control.Monad.void (OutputStream.write outputStream (jgetBytes sqlStatementLine))
            Control.Monad.void (StreamUtil.close ((jio (StreamUtil.getInstance))) (javaCast outputStream))
            javaReturn ((((jget (this).tABLE_LABEL) ++ tableName) ++ (jget (this).bACKUP_SUCCESS)))


restoreTable :: (JavaObjectClass this_) => this_ -> AbSqlTable.AbSqlTable -> Portion.Portion -> IO (String)
restoreTable object_ a1 a2 = jmethod object_ "restoreTable" (\() -> (restoreTable_impl (javaCast object_ :: AbSqlTableUtil))) () a1 a2

restoreTable_super :: (JavaObjectClass this_) => this_ -> AbSqlTable.AbSqlTable -> Portion.Portion -> IO (String)
restoreTable_super object_ a1 a2 = (restoreTable_impl (javaCast object_ :: AbSqlTableUtil)) a1 a2

restoreTable_impl :: AbSqlTableUtil -> AbSqlTable.AbSqlTable -> Portion.Portion -> IO (String)
restoreTable_impl this abSqlTable portion = do
    javaCatchReturn $ do
        tableName <- (AbSqlTable.getTableName abSqlTable)
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Restore Table Failed\nSQL Statement" this (jget (this).mETHOD_RESTORE_TABLE) e)
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jget (this).tABLE_LABEL))
            Control.Monad.void (StringMaker.append stringBuffer tableName)
            Control.Monad.void (StringMaker.append stringBuffer " Restoration Failed")
            javaReturn =<< (StringMaker.toString stringBuffer)
            ) $ do
            path <- jpure (((jio (URLGLOBALS.getMainPath)) ++ (jget ((jio (PATH_GLOBALS.getInstance))).bACKUP_PATH)))
            current <- jpure ((jio (Portion.getCurrent portion)))
            when (current == 0) $ do
                when (jio (Directory.create (jio (AbPath.new_1 path)))) $ do
                    when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).eRROR_CREATING) ++ path) this (jget (this).mETHOD_RESTORE_TABLE))
            backupFile <- (AbFile.createAbFile path (tableName ++ (jget (this).eXTENSION)))
            bufferedLineReader <- (BufferedLineReader.new_1 backupFile)
            size <- (BufferedLineReader.getSize bufferedLineReader)
            section <- jpure (((size `quot` (Prelude.fromIntegral (jio (Portion.getTotal portion)))) + 1))
            start <- jpure ((section * (Prelude.fromIntegral current)))
            end <- newIORef =<< jpure ((start + section) :: Int64)
            when ((jget end) > size) $ do
                jset end (size)
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jget (this).tOTAL_LABEL))
            Control.Monad.void (StringMaker.append stringBuffer size)
            Control.Monad.void (StringMaker.append stringBuffer (jget (this).sECTION_LABEL))
            Control.Monad.void (StringMaker.append stringBuffer start)
            Control.Monad.void (StringMaker.append stringBuffer (jget (this).dASH))
            Control.Monad.void (StringMaker.append stringBuffer (jget end))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuffer)) this (jget (this).mETHOD_RESTORE_TABLE))
            Control.Monad.void (BufferedLineReader.readUpToLines bufferedLineReader (start))
            line <- newIORef =<< jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))
            fix $ \loop -> pure () >>= \() -> when (((Prelude.fromIntegral (jio (BufferedLineReader.getCurrent bufferedLineReader))) < (jget end)) && (jio (BufferedLineReader.ready bufferedLineReader))) $ javaIteration (loop) $ do
                assignedValue <- (BufferedLineReader.readLine bufferedLineReader)
                jset line (assignedValue)
                when ((Prelude.length (jget line)) > 1) $ do
                    Control.Monad.void (AbSqlTable.executeSQLStatement abSqlTable (jget line))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).commonSeps)).sPACE))
            Control.Monad.void (StringMaker.append stringBuffer (jget (this).tABLE_LABEL))
            Control.Monad.void (StringMaker.append stringBuffer tableName)
            Control.Monad.void (StringMaker.append stringBuffer (jget (this).pORTION_RESTORED))
            javaReturn =<< (StringMaker.toString stringBuffer)


