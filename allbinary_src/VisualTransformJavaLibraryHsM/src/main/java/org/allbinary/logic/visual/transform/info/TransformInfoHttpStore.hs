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
-- package org.allbinary.logic.visual.transform.info
module TransformInfoHttpStore (module TransformInfoHttpStore, module TransformInfoHttp) where

import TransformInfoHttp hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getPath, getPath_super, getPath_impl, getTemplateFilePath, getTemplateFilePath_super, getTemplateFilePath_impl, getObjectConfigFilePath, getObjectConfigFilePath_super, getObjectConfigFilePath_impl, getDataFilePath, getDataFilePath_super, getDataFilePath_impl, setStoreName, setStoreName_super, setStoreName_impl, getStoreName, getStoreName_super, getStoreName_impl, logUtil, new_3_overload1, init_3_overload1, new_3_overload2, init_3_overload2)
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
import qualified BasicArrayList -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified TransformInfo -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified StoreFrontData -- org.allbinary.business.context.modules.storefront.StoreFrontData
import qualified StoreFrontInterface -- org.allbinary.business.context.modules.storefront.StoreFrontInterface
import qualified FREEBLISKET_PATH_GLOBALS -- org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified AbPathData -- org.allbinary.logic.io.path.AbPathData
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified TransformInfoHttp
import qualified TransformInfoHttpStoreInterface

default (Int, Int64, Double)

-- implements TransformInfoHttpStoreInterface
data TransformInfoHttpStore = TransformInfoHttpStore
    { header_ :: JavaHeader
    , base :: TransformInfoHttp.TransformInfoHttp
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull TransformInfoHttpStore where
    javaNull = javaNullRecord "TransformInfoHttpStore"

instance JavaEquals TransformInfoHttpStore where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformInfoHttpStore where
    (==) = jrecordEquals

instance JavaObjectClass TransformInfoHttpStore where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TransformInfoHttp.TransformInfoHttp) a => JavaFieldOf.JFieldOf n TransformInfoHttpStore a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TransformInfoHttpStore a where
    jfieldOf object = object.logUtil

newRecord_ :: IO TransformInfoHttpStore
newRecord_ = do
    base <- TransformInfoHttp.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = TransformInfoHttpStore header_ base logUtil
    jregisterLevel header_ this
    TransformInfoHttpStoreInterface.registerInterface_ header_
    jregisterMethod header_ "getPath" (\() -> getPath_impl this)
    jregisterMethod header_ "getTemplateFilePath" (\() -> getTemplateFilePath_impl this)
    jregisterMethod header_ "getObjectConfigFilePath" (\() -> getObjectConfigFilePath_impl this)
    jregisterMethod header_ "getDataFilePath" (\() -> getDataFilePath_impl this)
    jregisterMethod header_ "setStoreName" (\() -> setStoreName_impl this)
    jregisterMethod header_ "getStoreName" (\() -> getStoreName_impl this)
    pure this

initFields_ :: TransformInfoHttpStore -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO TransformInfoHttpStore
new_2 propertiesHashMap pageContext = do
    this <- newRecord_
    init_2 this propertiesHashMap pageContext
    pure this

init_2 :: TransformInfoHttpStore -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this propertiesHashMap pageContext = do
        TransformInfoHttp.init_3 this.base (propertiesHashMap) (pageContext) (True)
        initFields_ this
        pure () -- super(...) is in the record above
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Properties HashMap: " ++ (jio (HashMap.toString propertiesHashMap))) this (jget ((jget (this).base.base.commonStrings)).cONSTRUCTOR))
        pure ()

-- Java overloaded constructors with 3 parameters: call the overload for the types of the arguments
new_3 :: (JavaObjectClass o1) => o1 -> HashMap.HashMap -> PageContext.PageContext -> IO TransformInfoHttpStore
new_3 a1 a2 a3
    | jisInstanceOf a1 (javaNull :: HashMap.HashMap) = new_3_overload1 (javaCast a1 :: HashMap.HashMap) a2 a3
    | jisInstanceOf a1 (javaNull :: StoreFrontInterface.StoreFrontInterface) = new_3_overload2 (javaCast a1 :: StoreFrontInterface.StoreFrontInterface) a2 a3
    | otherwise = new_3_overload2 (javaCast a1 :: StoreFrontInterface.StoreFrontInterface) a2 a3

init_3 :: (JavaObjectClass o1) => TransformInfoHttpStore -> o1 -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_3 this a1 a2 a3
    | jisInstanceOf a1 (javaNull :: HashMap.HashMap) = init_3_overload1 this (javaCast a1 :: HashMap.HashMap) a2 a3
    | jisInstanceOf a1 (javaNull :: StoreFrontInterface.StoreFrontInterface) = init_3_overload2 this (javaCast a1 :: StoreFrontInterface.StoreFrontInterface) a2 a3
    | otherwise = init_3_overload2 this (javaCast a1 :: StoreFrontInterface.StoreFrontInterface) a2 a3


new_3_overload1 :: HashMap.HashMap -> HashMap.HashMap -> PageContext.PageContext -> IO TransformInfoHttpStore
new_3_overload1 databaseHashMap propertiesHashMap pageContext = do
    this <- newRecord_
    init_3_overload1 this databaseHashMap propertiesHashMap pageContext
    pure this

init_3_overload1 :: TransformInfoHttpStore -> HashMap.HashMap -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_3_overload1 this databaseHashMap propertiesHashMap pageContext = do
        TransformInfoHttp.init_3 this.base (databaseHashMap) (propertiesHashMap) (pageContext)
        initFields_ this
        pure () -- super(...) is in the record above
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer "Database HashMap: ")
            Control.Monad.void (StringMaker.append stringBuffer (jio (HashMap.toString databaseHashMap)))
            Control.Monad.void (StringMaker.append stringBuffer "\nProperties HashMap: ")
            Control.Monad.void (StringMaker.append stringBuffer (jio (HashMap.toString propertiesHashMap)))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuffer)) this "Constructor(HashMap, HashMap , PageContext)")
        Control.Monad.void (TransformInfoHttpStore.setStoreName this (javaCast (jio (HashMap.get databaseHashMap (jget ((jio (StoreFrontData.getInstance))).nAME))) :: String))
        pure ()

new_3_overload2 :: StoreFrontInterface.StoreFrontInterface -> HashMap.HashMap -> PageContext.PageContext -> IO TransformInfoHttpStore
new_3_overload2 storeFrontInterface propertiesHashMap pageContext = do
    this <- newRecord_
    init_3_overload2 this storeFrontInterface propertiesHashMap pageContext
    pure this

init_3_overload2 :: TransformInfoHttpStore -> StoreFrontInterface.StoreFrontInterface -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_3_overload2 this storeFrontInterface propertiesHashMap pageContext = do
        TransformInfoHttp.init_2 this.base (propertiesHashMap) (pageContext)
        initFields_ this
        pure () -- super(...) is in the record above
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Properties HashMap: " ++ (jio (HashMap.toString propertiesHashMap))) this (jget ((jget (this).base.base.commonStrings)).cONSTRUCTOR))
        Control.Monad.void (TransformInfoHttpStore.setStoreName this (jio (StoreFrontInterface.getName storeFrontInterface)))
        pure ()


-- throws Exception
getPath :: (JavaObjectClass this_) => this_ -> IO (String)
getPath object_ = jmethod object_ "getPath" (\() -> (getPath_impl (javaCast object_ :: TransformInfoHttpStore))) ()

getPath_super :: (JavaObjectClass this_) => this_ -> IO (String)
getPath_super object_ = (getPath_impl (javaCast object_ :: TransformInfoHttpStore))

getPath_impl :: TransformInfoHttpStore -> IO (String)
getPath_impl this = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jio (URLGLOBALS.getMainPath)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (FREEBLISKET_PATH_GLOBALS.getInstance))).xSLPATH))
        Control.Monad.void (StringMaker.append stringBuffer (jio (TransformInfoHttpStore.getStoreName this)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (AbPathData.getInstance))).sEPARATOR))
        (StringMaker.toString stringBuffer)


-- throws Exception
getTemplateFilePath :: (JavaObjectClass this_) => this_ -> IO (AbPath.AbPath)
getTemplateFilePath object_ = jmethod object_ "getTemplateFilePath" (\() -> (getTemplateFilePath_impl (javaCast object_ :: TransformInfoHttpStore))) ()

getTemplateFilePath_super :: (JavaObjectClass this_) => this_ -> IO (AbPath.AbPath)
getTemplateFilePath_super object_ = (getTemplateFilePath_impl (javaCast object_ :: TransformInfoHttpStore))

getTemplateFilePath_impl :: TransformInfoHttpStore -> IO (AbPath.AbPath)
getTemplateFilePath_impl this = do
        (AbPath.new_2 (jio (TransformInfoHttpStore.getPath this)) (jio (TransformInfoHttp.getTemplateFile this)))


-- throws Exception
getObjectConfigFilePath :: (JavaObjectClass this_) => this_ -> IO (AbPath.AbPath)
getObjectConfigFilePath object_ = jmethod object_ "getObjectConfigFilePath" (\() -> (getObjectConfigFilePath_impl (javaCast object_ :: TransformInfoHttpStore))) ()

getObjectConfigFilePath_super :: (JavaObjectClass this_) => this_ -> IO (AbPath.AbPath)
getObjectConfigFilePath_super object_ = (getObjectConfigFilePath_impl (javaCast object_ :: TransformInfoHttpStore))

getObjectConfigFilePath_impl :: TransformInfoHttpStore -> IO (AbPath.AbPath)
getObjectConfigFilePath_impl this = do
        (AbPath.new_2 (jio (TransformInfoHttpStore.getPath this)) (jio (TransformInfoHttp.getObjectConfigFile this)))


-- throws Exception
getDataFilePath :: (JavaObjectClass this_) => this_ -> IO (AbPath.AbPath)
getDataFilePath object_ = jmethod object_ "getDataFilePath" (\() -> (getDataFilePath_impl (javaCast object_ :: TransformInfoHttpStore))) ()

getDataFilePath_super :: (JavaObjectClass this_) => this_ -> IO (AbPath.AbPath)
getDataFilePath_super object_ = (getDataFilePath_impl (javaCast object_ :: TransformInfoHttpStore))

getDataFilePath_impl :: TransformInfoHttpStore -> IO (AbPath.AbPath)
getDataFilePath_impl this = do
        (AbPath.new_2 (jio (TransformInfoHttpStore.getPath this)) (jio (TransformInfoHttp.getDataFile this)))


setStoreName :: (JavaObjectClass this_) => this_ -> String -> IO (())
setStoreName object_ a1 = jmethod object_ "setStoreName" (\() -> (setStoreName_impl (javaCast object_ :: TransformInfoHttpStore))) () a1

setStoreName_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setStoreName_super object_ a1 = (setStoreName_impl (javaCast object_ :: TransformInfoHttpStore)) a1

setStoreName_impl :: TransformInfoHttpStore -> String -> IO (())
setStoreName_impl this value = do
        Control.Monad.void (TransformInfoHttp.setStoreName_super this.base value)
        pure ()


getStoreName :: (JavaObjectClass this_) => this_ -> IO (String)
getStoreName object_ = jmethod object_ "getStoreName" (\() -> (getStoreName_impl (javaCast object_ :: TransformInfoHttpStore))) ()

getStoreName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getStoreName_super object_ = (getStoreName_impl (javaCast object_ :: TransformInfoHttpStore))

getStoreName_impl :: TransformInfoHttpStore -> IO (String)
getStoreName_impl this = do
        (TransformInfoHttp.getStoreName_super this.base)


