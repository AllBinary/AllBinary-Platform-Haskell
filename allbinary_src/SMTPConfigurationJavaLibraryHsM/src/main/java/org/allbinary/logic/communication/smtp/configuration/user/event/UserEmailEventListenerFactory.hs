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
-- package org.allbinary.logic.communication.smtp.configuration.user.event
module UserEmailEventListenerFactory where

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
import qualified UserEmailEventConfigurationInterface -- same package or java.lang
import qualified UserInterface -- org.allbinary.business.user.UserInterface
import qualified UserEmailEventListenerInterface -- org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface
import qualified AbeFactory -- org.allbinary.logic.system.loader.AbeFactory
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

default (Int, Int64, Double)

data UserEmailEventListenerFactory = UserEmailEventListenerFactory
    { header_ :: JavaHeader
    }

instance JavaNull UserEmailEventListenerFactory where
    javaNull = javaNullRecord "UserEmailEventListenerFactory"

instance JavaEquals UserEmailEventListenerFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq UserEmailEventListenerFactory where
    (==) = jrecordEquals

instance JavaObjectClass UserEmailEventListenerFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventListenerFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO UserEmailEventListenerFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = UserEmailEventListenerFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: UserEmailEventListenerFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO UserEmailEventListenerFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: UserEmailEventListenerFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance :: AbeClientInformationInterface.AbeClientInformationInterface -> UserEmailEventConfigurationInterface.UserEmailEventConfigurationInterface -> UserInterface.UserInterface -> IO (UserEmailEventListenerInterface.UserEmailEventListenerInterface)
getInstance abeClientInformation userEmailEventConfigurationInterface userInterface = do
        params <- jpure ((jnewArray (1) javaNull))
        classes <- jpure ((jnewArray (1) javaNull))
        jsetIndex classes (0) ((JavaClass "UserInterface"))
        jsetIndex params (0) ((jtoObject (javaCast userInterface :: Any.Any)))
        jpure ((javaCast (jio (AbeFactory.getInstance_j4 ((jio (AbeFactory.getInstance_j0))) abeClientInformation (jio (UserEmailEventConfigurationInterface.getEventListenerClassPath userEmailEventConfigurationInterface)) classes params)) :: UserEmailEventListenerInterface.UserEmailEventListenerInterface))


