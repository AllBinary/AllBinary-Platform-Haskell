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
module StoreFrontTag (module StoreFrontTag, module CustomTagSupport) where

import CustomTagSupport hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setCommand, setCommand_super, setCommand_impl, setStoreName, setStoreName_super, setStoreName_impl, getCurrentLocation, getCurrentLocation_super, getCurrentLocation_impl, getCurrentHomeLocation, getCurrentHomeLocation_super, getCurrentHomeLocation_impl, doStartTag, doStartTag_super, doStartTag_impl, logUtil, command, storeName, propertiesHashMap)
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
import qualified StoreFrontHelperFactory -- admin.taghelpers.StoreFrontHelperFactory
import qualified StoreFrontData -- org.allbinary.business.context.modules.storefront.StoreFrontData
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified AbResponseHandler -- org.allbinary.logic.communication.http.request.AbResponseHandler
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException
import qualified CustomTagSupport -- tags.CustomTagSupport
import qualified GLOBALS2 -- org.allbinary.globals.GLOBALS2
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data StoreFrontTag = StoreFrontTag
    { header_ :: JavaHeader
    , base :: CustomTagSupport.CustomTagSupport
    , logUtil :: IORef (LogUtil.LogUtil)
    , command :: IORef (String)
    , storeName :: IORef (String)
    , propertiesHashMap :: IORef (HashMap.HashMap)
    }

instance JavaNull StoreFrontTag where
    javaNull = javaNullRecord "StoreFrontTag"

instance JavaEquals StoreFrontTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StoreFrontTag where
    (==) = jrecordEquals

instance JavaObjectClass StoreFrontTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.tags.StoreFrontTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CustomTagSupport.CustomTagSupport) a => JavaFieldOf.JFieldOf n StoreFrontTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" StoreFrontTag a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "command" StoreFrontTag a where
    jfieldOf object = object.command

instance (a ~ (String)) => JavaFieldOf.JFieldOf "storeName" StoreFrontTag a where
    jfieldOf object = object.storeName

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "propertiesHashMap" StoreFrontTag a where
    jfieldOf object = object.propertiesHashMap

newRecord_ :: IO StoreFrontTag
newRecord_ = do
    base <- CustomTagSupport.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    command <- newIORef ""
    storeName <- newIORef ""
    propertiesHashMap <- newIORef javaNull
    let this = StoreFrontTag header_ base logUtil command storeName propertiesHashMap
    jregisterLevel header_ this
    jregisterMethod header_ "setCommand" (\() -> setCommand_impl this)
    jregisterMethod header_ "setStoreName" (\() -> setStoreName_impl this)
    jregisterMethod header_ "getCurrentLocation" (\() -> getCurrentLocation_impl this)
    jregisterMethod header_ "getCurrentHomeLocation" (\() -> getCurrentHomeLocation_impl this)
    jregisterMethod header_ "doStartTag" (\() -> doStartTag_impl this)
    pure this

initFields_ :: StoreFrontTag -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO StoreFrontTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: StoreFrontTag -> IO ()
init_ this = do
        CustomTagSupport.init_ this.base
        initFields_ this
        pure ()
        pure ()


setCommand :: (JavaObjectClass this_) => this_ -> String -> IO (())
setCommand object_ a1 = jmethod object_ "setCommand" (\() -> (setCommand_impl (javaCast object_ :: StoreFrontTag))) () a1

setCommand_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setCommand_super object_ a1 = (setCommand_impl (javaCast object_ :: StoreFrontTag)) a1

setCommand_impl :: StoreFrontTag -> String -> IO (())
setCommand_impl this command = do
        jset (this).command (command)
        pure ()


setStoreName :: (JavaObjectClass this_) => this_ -> String -> IO (())
setStoreName object_ a1 = jmethod object_ "setStoreName" (\() -> (setStoreName_impl (javaCast object_ :: StoreFrontTag))) () a1

setStoreName_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setStoreName_super object_ a1 = (setStoreName_impl (javaCast object_ :: StoreFrontTag)) a1

setStoreName_impl :: StoreFrontTag -> String -> IO (())
setStoreName_impl this value = do
        jset (this).storeName (value)
        pure ()


-- throws LicensingException
getCurrentLocation :: (JavaObjectClass this_) => this_ -> IO (String)
getCurrentLocation object_ = jmethod object_ "getCurrentLocation" (\() -> (getCurrentLocation_impl (javaCast object_ :: StoreFrontTag))) ()

getCurrentLocation_super :: (JavaObjectClass this_) => this_ -> IO (String)
getCurrentLocation_super object_ = (getCurrentLocation_impl (javaCast object_ :: StoreFrontTag))

getCurrentLocation_impl :: StoreFrontTag -> IO (String)
getCurrentLocation_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaThrow (e)
            ) $ do
            anyType <- (StoreFrontHelperFactory.getInstance ((jio (StoreFrontHelperFactory.new_))) (jget (this).propertiesHashMap) (jget (this).base.pageContext))
            method <- (Class.getMethod ((jio (jobjectGetClass anyType))) "getCurrentLocation" javaNull)
            result <- jpure ((javaCast (jio (Method.invoke method (jtoObject (anyType)) (javaNull))) :: String))
            javaReturn (result)


-- throws LicensingException
getCurrentHomeLocation :: (JavaObjectClass this_) => this_ -> IO (String)
getCurrentHomeLocation object_ = jmethod object_ "getCurrentHomeLocation" (\() -> (getCurrentHomeLocation_impl (javaCast object_ :: StoreFrontTag))) ()

getCurrentHomeLocation_super :: (JavaObjectClass this_) => this_ -> IO (String)
getCurrentHomeLocation_super object_ = (getCurrentHomeLocation_impl (javaCast object_ :: StoreFrontTag))

getCurrentHomeLocation_impl :: StoreFrontTag -> IO (String)
getCurrentHomeLocation_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaThrow (e)
            ) $ do
            anyType <- (StoreFrontHelperFactory.getInstance ((jio (StoreFrontHelperFactory.new_))) (jget (this).propertiesHashMap) (jget (this).base.pageContext))
            method <- (Class.getMethod ((jio (jobjectGetClass anyType))) "getCurrentHomeLocation" javaNull)
            result <- jpure ((javaCast (jio (Method.invoke method (jtoObject (anyType)) (javaNull))) :: String))
            javaReturn (result)


-- throws JspTagException
doStartTag :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag object_ = jmethod object_ "doStartTag" (\() -> (doStartTag_impl (javaCast object_ :: StoreFrontTag))) ()

doStartTag_super :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag_super object_ = (doStartTag_impl (javaCast object_ :: StoreFrontTag))

doStartTag_impl :: StoreFrontTag -> IO (Int)
doStartTag_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (AbResponseHandler.sendJspTagLicensingRedirect (jget (this).base.pageContext) (javaCast e))
            javaReturn (sKIP_BODY :: Int)
            ) $ do
            when ((jget (this).command) /= javaNull) $ do
                assignedValue <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
                jset (this).propertiesHashMap (assignedValue)
                Control.Monad.void (HashMap.put ((jget (this).propertiesHashMap)) (jget ((jio (StoreFrontData.getInstance))).nAME) (jget (this).storeName))
                if ((Prelude.fromEnum (Prelude.compare (jget (this).command) (GLOBALS2.gETCURRENTLOCATION)) - 1) == 0) then do
                    Control.Monad.void (pageContext.print ((jio (pageContext.getOut))) (jio (StoreFrontTag.getCurrentLocation this)))
                else when ((Prelude.fromEnum (Prelude.compare (jget (this).command) (GLOBALS2.gETCURRENTHOMELOCATION)) - 1) == 0) $ do
                    Control.Monad.void (pageContext.print ((jio (pageContext.getOut))) (jio (StoreFrontTag.getCurrentHomeLocation this)))
            javaReturn (sKIP_BODY :: Int)


