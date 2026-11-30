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
-- package org.allbinary.logic.communication.smtp.event.modules.log
module LogUserEmailEventListenerModule where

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
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified EmailEvent -- org.allbinary.logic.communication.smtp.event.EmailEvent
import qualified UserEmailEventListenerInterface -- org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

-- implements UserEmailEventListenerInterface
data LogUserEmailEventListenerModule = LogUserEmailEventListenerModule
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull LogUserEmailEventListenerModule where
    javaNull = javaNullRecord "LogUserEmailEventListenerModule"

instance JavaEquals LogUserEmailEventListenerModule where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq LogUserEmailEventListenerModule where
    (==) = jrecordEquals

instance JavaObjectClass LogUserEmailEventListenerModule where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" LogUserEmailEventListenerModule a where
    jfieldOf object = object.logUtil

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO LogUserEmailEventListenerModule
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = LogUserEmailEventListenerModule header_ logUtil
    jregisterLevel header_ this
    UserEmailEventListenerInterface.registerInterface_ header_
    jregisterMethod header_ "onEmailSendRequest" (\() -> onEmailSendRequest_impl this)
    pure this

initFields_ :: LogUserEmailEventListenerModule -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO LogUserEmailEventListenerModule
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: LogUserEmailEventListenerModule -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
onEmailSendRequest :: (JavaObjectClass this_) => this_ -> EmailEvent.EmailEvent -> IO (())
onEmailSendRequest object_ a1 = jmethod object_ "onEmailSendRequest" (\() -> (onEmailSendRequest_impl (javaCast object_ :: LogUserEmailEventListenerModule))) () a1

onEmailSendRequest_super :: (JavaObjectClass this_) => this_ -> EmailEvent.EmailEvent -> IO (())
onEmailSendRequest_super object_ a1 = (onEmailSendRequest_impl (javaCast object_ :: LogUserEmailEventListenerModule)) a1

onEmailSendRequest_impl :: LogUserEmailEventListenerModule -> EmailEvent.EmailEvent -> IO (())
onEmailSendRequest_impl this userEmailInfoEvent = do
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eMAILLOGGING))) $ do
            message <- jpure (("Logging EmailEvent - Temporary Listener for debugging.\n\n" ++ (jio (EmailEvent.toString userEmailInfoEvent))))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) message this "onEmailSendRequest")
        pure ()


