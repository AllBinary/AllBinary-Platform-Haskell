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
module StoreValidationTransformTag (module StoreValidationTransformTag, module ValidationTransformTag) where

import ValidationTransformTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setStoreName, setStoreName_super, setStoreName_impl, doStartTag, doStartTag_super, doStartTag_impl, logUtil, storeName)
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
import qualified HashMap -- same package or java.lang
import qualified TagStrings -- same package or java.lang
import qualified TransformTag -- same package or java.lang
import qualified TransformInfoTag -- same package or java.lang
import qualified ModifyTag -- same package or java.lang
import qualified HelperTag -- same package or java.lang
import qualified PropertiesTag -- same package or java.lang
import qualified CommandTag -- same package or java.lang
import qualified JspTagException -- javax.servlet.jsp.JspTagException
import qualified StoreFrontData -- org.allbinary.business.context.modules.storefront.StoreFrontData
import qualified AbResponseHandler -- org.allbinary.logic.communication.http.request.AbResponseHandler
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified ValidationTransformTag

default (Int, Int64, Double)

data StoreValidationTransformTag = StoreValidationTransformTag
    { header_ :: JavaHeader
    , base :: ValidationTransformTag.ValidationTransformTag
    , logUtil :: IORef (LogUtil.LogUtil)
    , storeName :: IORef (String)
    }

instance JavaNull StoreValidationTransformTag where
    javaNull = javaNullRecord "StoreValidationTransformTag"

instance JavaEquals StoreValidationTransformTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StoreValidationTransformTag where
    (==) = jrecordEquals

instance JavaObjectClass StoreValidationTransformTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "tags.StoreValidationTransformTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ValidationTransformTag.ValidationTransformTag) a => JavaFieldOf.JFieldOf n StoreValidationTransformTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" StoreValidationTransformTag a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "storeName" StoreValidationTransformTag a where
    jfieldOf object = object.storeName

newRecord_ :: IO StoreValidationTransformTag
newRecord_ = do
    base <- ValidationTransformTag.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    storeName <- newIORef ""
    let this = StoreValidationTransformTag header_ base logUtil storeName
    jregisterLevel header_ this
    jregisterMethod header_ "setStoreName" (\() -> setStoreName_impl this)
    jregisterMethod header_ "doStartTag" (\() -> doStartTag_impl this)
    pure this

initFields_ :: StoreValidationTransformTag -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO StoreValidationTransformTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: StoreValidationTransformTag -> IO ()
init_ this = do
        ValidationTransformTag.init_ this.base
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


setStoreName :: (JavaObjectClass this_) => this_ -> String -> IO (())
setStoreName object_ a1 = jmethod object_ "setStoreName" (\() -> (setStoreName_impl (javaCast object_ :: StoreValidationTransformTag))) () a1

setStoreName_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setStoreName_super object_ a1 = (setStoreName_impl (javaCast object_ :: StoreValidationTransformTag)) a1

setStoreName_impl :: StoreValidationTransformTag -> String -> IO (())
setStoreName_impl this value = do
        jset (this).storeName (value)
        Control.Monad.void (HashMap.put ((jio (ValidationTransformTag.getPropertiesHashMap this))) (jget ((jio (StoreFrontData.getInstance))).nAME) (jget (this).storeName))
        pure ()


-- throws JspTagException
doStartTag :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag object_ = jmethod object_ "doStartTag" (\() -> (doStartTag_impl (javaCast object_ :: StoreValidationTransformTag))) ()

doStartTag_super :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag_super object_ = (doStartTag_impl (javaCast object_ :: StoreValidationTransformTag))

doStartTag_impl :: StoreValidationTransformTag -> IO (Int)
doStartTag_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (AbResponseHandler.sendJspTagRedirect (jget (this).base.pageContext) e)
            javaReturn (sKIP_BODY :: Int)
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).jSPTAG))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Tag Start" this (jget ((jget (JavaFieldOf.jfieldOf @"tagStrings" this))).dO_START_TAG))
            javaReturn =<< (ValidationTransformTag.doStartTag_super this.base)


