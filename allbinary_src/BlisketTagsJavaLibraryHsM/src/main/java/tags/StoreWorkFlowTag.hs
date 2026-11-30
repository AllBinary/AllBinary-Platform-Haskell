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
-- package tags
module StoreWorkFlowTag (module StoreWorkFlowTag, module HelperTag) where

import HelperTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setName, setName_super, setName_impl, process, process_super, process_impl, doStartTag, doStartTag_super, doStartTag_impl, logUtil, viewName, viewFile)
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
import qualified Class -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified HashMap -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified TagStrings -- same package or java.lang
import qualified PropertiesTag -- same package or java.lang
import qualified CommandTag -- same package or java.lang
import qualified CustomTagSupport -- same package or java.lang
import qualified TagHelperFactory -- same package or java.lang
import qualified Method -- java.lang.reflect.Method
import qualified JspTagException -- javax.servlet.jsp.JspTagException
import qualified AbResponseHandler -- org.allbinary.logic.communication.http.request.AbResponseHandler
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException
import qualified TransformInfoData -- org.allbinary.logic.visual.transform.info.TransformInfoData
import qualified StoreTagWorkFlowHelperFactory -- taghelpers.StoreTagWorkFlowHelperFactory
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified HelperTag

default (Int, Int64, Double)

data StoreWorkFlowTag = StoreWorkFlowTag
    { header_ :: JavaHeader
    , base :: HelperTag.HelperTag
    , logUtil :: IORef (LogUtil.LogUtil)
    , viewName :: IORef (String)
    , viewFile :: IORef (String)
    }

instance JavaNull StoreWorkFlowTag where
    javaNull = javaNullRecord "StoreWorkFlowTag"

instance JavaEquals StoreWorkFlowTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StoreWorkFlowTag where
    (==) = jrecordEquals

instance JavaObjectClass StoreWorkFlowTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "tags.StoreWorkFlowTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HelperTag.HelperTag) a => JavaFieldOf.JFieldOf n StoreWorkFlowTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" StoreWorkFlowTag a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "viewName" StoreWorkFlowTag a where
    jfieldOf object = object.viewName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "viewFile" StoreWorkFlowTag a where
    jfieldOf object = object.viewFile

newRecord_ :: IO StoreWorkFlowTag
newRecord_ = do
    base <- HelperTag.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    viewName <- newIORef ""
    viewFile <- newIORef ""
    let this = StoreWorkFlowTag header_ base logUtil viewName viewFile
    jregisterLevel header_ this
    jregisterMethod header_ "setName" (\() -> setName_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "doStartTag" (\() -> doStartTag_impl this)
    pure this

initFields_ :: StoreWorkFlowTag -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO StoreWorkFlowTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: StoreWorkFlowTag -> IO ()
init_ this = do
        HelperTag.init_1 this.base (javaCast (jio (StoreTagWorkFlowHelperFactory.new_)))
        initFields_ this
        pure () -- super(...) is in the record above
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).jSPTAG))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


setName :: (JavaObjectClass this_) => this_ -> String -> IO (())
setName object_ a1 = jmethod object_ "setName" (\() -> (setName_impl (javaCast object_ :: StoreWorkFlowTag))) () a1

setName_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setName_super object_ a1 = (setName_impl (javaCast object_ :: StoreWorkFlowTag)) a1

setName_impl :: StoreWorkFlowTag -> String -> IO (())
setName_impl this value = do
        jset (this).viewName (value)
        Control.Monad.void (HashMap.put ((jio (HelperTag.getPropertiesHashMap this))) (jget ((jio (TransformInfoData.getInstance))).nAME) (jget (this).viewName))
        pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> IO (Int)
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: StoreWorkFlowTag))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (Int)
process_super object_ = (process_impl (javaCast object_ :: StoreWorkFlowTag))

process_impl :: StoreWorkFlowTag -> IO (Int)
process_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS) e)
            javaThrow (e)
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).jSPTAG))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
            helperClass <- (jobjectGetClass (jio (HelperTag.getHelper this)))
            method <- (Class.getMethod helperClass (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" this))).pROCESS) javaNull)
            result <- jpure ((javaCast (jio (Method.invoke method (jtoObject ((jio (HelperTag.getHelper this)))) (javaNull))) :: Int))
            javaReturn (result :: Int)


-- throws JspTagException
doStartTag :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag object_ = jmethod object_ "doStartTag" (\() -> (doStartTag_impl (javaCast object_ :: StoreWorkFlowTag))) ()

doStartTag_super :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag_super object_ = (doStartTag_impl (javaCast object_ :: StoreWorkFlowTag))

doStartTag_impl :: StoreWorkFlowTag -> IO (Int)
doStartTag_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (AbResponseHandler.sendJspTagLicensingRedirect (jget (this).base.pageContext) (javaCast e))
            javaReturn (sKIP_BODY :: Int)
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).jSPTAG))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"tagStrings" this))).dO_START_TAG))
            Control.Monad.void (HelperTag.setHelper this)
            javaReturn =<< (StoreWorkFlowTag.process this)


