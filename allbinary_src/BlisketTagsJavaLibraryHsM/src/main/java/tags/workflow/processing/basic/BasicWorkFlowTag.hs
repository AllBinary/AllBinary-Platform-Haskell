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
-- package tags.workflow.processing.basic
module BasicWorkFlowTag (module BasicWorkFlowTag, module StoreWorkFlowTag) where

import StoreWorkFlowTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, doStartTag, doStartTag_super, doStartTag_impl, logUtil)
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
import qualified HashMap -- same package or java.lang
import qualified TagStrings -- same package or java.lang
import qualified HelperTag -- same package or java.lang
import qualified PropertiesTag -- same package or java.lang
import qualified CommandTag -- same package or java.lang
import qualified CustomTagSupport -- same package or java.lang
import qualified JspTagException -- javax.servlet.jsp.JspTagException
import qualified DynamicObjectData -- org.allbinary.business.DynamicObjectData
import qualified AbResponseHandler -- org.allbinary.logic.communication.http.request.AbResponseHandler
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StoreWorkFlowTag -- tags.StoreWorkFlowTag
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data BasicWorkFlowTag = BasicWorkFlowTag
    { header_ :: JavaHeader
    , base :: StoreWorkFlowTag.StoreWorkFlowTag
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull BasicWorkFlowTag where
    javaNull = javaNullRecord "BasicWorkFlowTag"

instance JavaEquals BasicWorkFlowTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasicWorkFlowTag where
    (==) = jrecordEquals

instance JavaObjectClass BasicWorkFlowTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "tags.workflow.processing.basic.BasicWorkFlowTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (StoreWorkFlowTag.StoreWorkFlowTag) a => JavaFieldOf.JFieldOf n BasicWorkFlowTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BasicWorkFlowTag a where
    jfieldOf object = object.logUtil

newRecord_ :: IO BasicWorkFlowTag
newRecord_ = do
    base <- StoreWorkFlowTag.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = BasicWorkFlowTag header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "doStartTag" (\() -> doStartTag_impl this)
    pure this

initFields_ :: BasicWorkFlowTag -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO BasicWorkFlowTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BasicWorkFlowTag -> IO ()
init_ this = do
        StoreWorkFlowTag.init_ this.base
        initFields_ this
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).jSPTAG))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


-- throws JspTagException
doStartTag :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag object_ = jmethod object_ "doStartTag" (\() -> (doStartTag_impl (javaCast object_ :: BasicWorkFlowTag))) ()

doStartTag_super :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag_super object_ = (doStartTag_impl (javaCast object_ :: BasicWorkFlowTag))

doStartTag_impl :: BasicWorkFlowTag -> IO (Int)
doStartTag_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (AbResponseHandler.sendJspTagRedirect (jget (this).base.pageContext) e)
            javaReturn (sKIP_BODY :: Int)
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).jSPTAG))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"tagStrings" this))).dO_START_TAG))
            Control.Monad.void (HashMap.put ((jio (StoreWorkFlowTag.getPropertiesHashMap this))) (DynamicObjectData.nAME) "workflows.template.data.BasicStoreWorkFlow")
            javaReturn =<< (StoreWorkFlowTag.doStartTag_super this.base)


