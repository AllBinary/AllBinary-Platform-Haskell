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
-- package admin.tags
module BasicTextEmailTag (module BasicTextEmailTag, module CustomTagSupport) where

import CustomTagSupport hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setSubject, setSubject_super, setSubject_impl, setBody, setBody_super, setBody_impl, send, send_super, send_impl, doStartTag, doStartTag_super, doStartTag_impl, logUtil, subject, body)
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
import qualified Class -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified TagHelperFactory -- same package or java.lang
import qualified Method -- java.lang.reflect.Method
import qualified HashMap -- java.util.HashMap
import qualified JspTagException -- javax.servlet.jsp.JspTagException
import qualified BasicTextEmailHelperFactory -- admin.taghelpers.BasicTextEmailHelperFactory
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified AbResponseHandler -- org.allbinary.logic.communication.http.request.AbResponseHandler
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CustomTagSupport -- tags.CustomTagSupport
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data BasicTextEmailTag = BasicTextEmailTag
    { header_ :: JavaHeader
    , base :: CustomTagSupport.CustomTagSupport
    , logUtil :: IORef (LogUtil.LogUtil)
    , subject :: IORef (String)
    , body :: IORef (String)
    }

instance JavaNull BasicTextEmailTag where
    javaNull = javaNullRecord "BasicTextEmailTag"

instance JavaEquals BasicTextEmailTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasicTextEmailTag where
    (==) = jrecordEquals

instance JavaObjectClass BasicTextEmailTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.tags.BasicTextEmailTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CustomTagSupport.CustomTagSupport) a => JavaFieldOf.JFieldOf n BasicTextEmailTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BasicTextEmailTag a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "subject" BasicTextEmailTag a where
    jfieldOf object = object.subject

instance (a ~ (String)) => JavaFieldOf.JFieldOf "body" BasicTextEmailTag a where
    jfieldOf object = object.body

newRecord_ :: IO BasicTextEmailTag
newRecord_ = do
    base <- CustomTagSupport.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    subject <- newIORef ""
    body <- newIORef ""
    let this = BasicTextEmailTag header_ base logUtil subject body
    jregisterLevel header_ this
    jregisterMethod header_ "setSubject" (\() -> setSubject_impl this)
    jregisterMethod header_ "setBody" (\() -> setBody_impl this)
    jregisterMethod header_ "send" (\() -> send_impl this)
    jregisterMethod header_ "doStartTag" (\() -> doStartTag_impl this)
    pure this

initFields_ :: BasicTextEmailTag -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO BasicTextEmailTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BasicTextEmailTag -> IO ()
init_ this = do
        CustomTagSupport.init_ this.base
        initFields_ this
        pure ()
        pure ()


setSubject :: (JavaObjectClass this_) => this_ -> String -> IO (())
setSubject object_ a1 = jmethod object_ "setSubject" (\() -> (setSubject_impl (javaCast object_ :: BasicTextEmailTag))) () a1

setSubject_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setSubject_super object_ a1 = (setSubject_impl (javaCast object_ :: BasicTextEmailTag)) a1

setSubject_impl :: BasicTextEmailTag -> String -> IO (())
setSubject_impl this value = do
        jset (this).subject (value)
        pure ()


setBody :: (JavaObjectClass this_) => this_ -> String -> IO (())
setBody object_ a1 = jmethod object_ "setBody" (\() -> (setBody_impl (javaCast object_ :: BasicTextEmailTag))) () a1

setBody_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setBody_super object_ a1 = (setBody_impl (javaCast object_ :: BasicTextEmailTag)) a1

setBody_impl :: BasicTextEmailTag -> String -> IO (())
setBody_impl this value = do
        jset (this).body (value)
        pure ()


send :: (JavaObjectClass this_) => this_ -> IO (String)
send object_ = jmethod object_ "send" (\() -> (send_impl (javaCast object_ :: BasicTextEmailTag))) ()

send_super :: (JavaObjectClass this_) => this_ -> IO (String)
send_super object_ = (send_impl (javaCast object_ :: BasicTextEmailTag))

send_impl :: BasicTextEmailTag -> IO (String)
send_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to Send Email.")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "send()" e)
            javaReturn (error)
            ) $ do
            propertiesHashMap <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            Control.Monad.void (HashMap.put propertiesHashMap "Subject" (jget (this).subject))
            Control.Monad.void (HashMap.put propertiesHashMap "Body" (jget (this).body))
            anyType <- (BasicTextEmailHelperFactory.getInstance ((jio (BasicTextEmailHelperFactory.new_))) propertiesHashMap (jget (this).base.pageContext))
            method <- (Class.getMethod ((jio (jobjectGetClass anyType))) "send" javaNull)
            Control.Monad.void (Method.invoke method (jtoObject (anyType)) (javaNull))
            javaReturn ("Email Sent")


-- throws JspTagException
doStartTag :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag object_ = jmethod object_ "doStartTag" (\() -> (doStartTag_impl (javaCast object_ :: BasicTextEmailTag))) ()

doStartTag_super :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag_super object_ = (doStartTag_impl (javaCast object_ :: BasicTextEmailTag))

doStartTag_impl :: BasicTextEmailTag -> IO (Int)
doStartTag_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (AbResponseHandler.sendJspTagRedirect (jget (this).base.pageContext) e)
            javaReturn (sKIP_BODY :: Int)
            ) $ do
            Control.Monad.void (print ((jio (getOut ((jget (this).base.pageContext))))) (jio (BasicTextEmailTag.send this)))
            javaReturn (sKIP_BODY :: Int)


