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
-- package admin.taghelpers
module CustomLoaderHelperFactory where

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
import qualified HelperFactory -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException
import qualified ServiceClientInformationInterfaceFactory -- org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
import qualified TagHelperFactoryInterface

default (Int, Int64, Double)

-- implements TagHelperFactoryInterface
data CustomLoaderHelperFactory = CustomLoaderHelperFactory
    { header_ :: JavaHeader
    }

instance JavaNull CustomLoaderHelperFactory where
    javaNull = javaNullRecord "CustomLoaderHelperFactory"

instance JavaEquals CustomLoaderHelperFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CustomLoaderHelperFactory where
    (==) = jrecordEquals

instance JavaObjectClass CustomLoaderHelperFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.CustomLoaderHelperFactory"

cLASSNAME :: String
cLASSNAME = "admin.taghelpers.CustomLoaderHelper"

fACTORYNAME :: String
fACTORYNAME = "CustomLoaderHelperFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CustomLoaderHelperFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = CustomLoaderHelperFactory header_
    jregisterLevel header_ this
    TagHelperFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance" (\() -> getInstance_j2_impl this)
    jregisterMethod header_ "getInstance_1" (\() -> getInstance_j1_impl this)
    pure this

initFields_ :: CustomLoaderHelperFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO CustomLoaderHelperFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CustomLoaderHelperFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws LicensingException
getInstance_j2 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> PageContext.PageContext -> IO (Any.Any)
getInstance_j2 object_ a1 a2 = jmethod object_ "getInstance" (\() -> (getInstance_j2_impl (javaCast object_ :: CustomLoaderHelperFactory))) () a1 a2

getInstance_j2_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> PageContext.PageContext -> IO (Any.Any)
getInstance_j2_super object_ a1 a2 = (getInstance_j2_impl (javaCast object_ :: CustomLoaderHelperFactory)) a1 a2

getInstance_j2_impl :: CustomLoaderHelperFactory -> HashMap.HashMap -> PageContext.PageContext -> IO (Any.Any)
getInstance_j2_impl this hashMap pageContext = do
        abeClientInformation <- (ServiceClientInformationInterfaceFactory.getInstance)
        (fmap jtoObject (HelperFactory.getInstance_j5 abeClientInformation fACTORYNAME cLASSNAME hashMap pageContext))


-- throws LicensingException
getInstance_j1 :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (Any.Any)
getInstance_j1 object_ a1 = jmethod object_ "getInstance_1" (\() -> (getInstance_j1_impl (javaCast object_ :: CustomLoaderHelperFactory))) () a1

getInstance_j1_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (Any.Any)
getInstance_j1_super object_ a1 = (getInstance_j1_impl (javaCast object_ :: CustomLoaderHelperFactory)) a1

getInstance_j1_impl :: CustomLoaderHelperFactory -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (Any.Any)
getInstance_j1_impl this abeClientInformation = do
        (fmap jtoObject (HelperFactory.getInstance_j3 abeClientInformation fACTORYNAME (CustomLoaderHelperFactory.cLASSNAME)))

-- The Java overloads of getInstance by their parameter count
class JArity_CustomLoaderHelperFactory_getInstance f_ where
    getInstance :: f_
instance (JavaObjectClass this_, a1 ~ (HashMap.HashMap), a2 ~ (PageContext.PageContext), r_ ~ (Any.Any)) => JArity_CustomLoaderHelperFactory_getInstance (this_ -> a1 -> a2 -> IO r_) where
    getInstance = getInstance_j2
instance (JavaObjectClass this_, a1 ~ (AbeClientInformationInterface.AbeClientInformationInterface), r_ ~ (Any.Any)) => JArity_CustomLoaderHelperFactory_getInstance (this_ -> a1 -> IO r_) where
    getInstance = getInstance_j1


