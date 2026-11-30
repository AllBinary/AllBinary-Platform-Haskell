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
module AdminConfigurationRequestHelperFactory (module AdminConfigurationRequestHelperFactory, module TagHelperFactory) where

import TagHelperFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, logUtil)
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
import qualified AdminConfigurationRequestHelper -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified ModifyTable -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified TagHelperFactory

default (Int, Int64, Double)

data AdminConfigurationRequestHelperFactory = AdminConfigurationRequestHelperFactory
    { header_ :: JavaHeader
    , base :: TagHelperFactory.TagHelperFactory
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull AdminConfigurationRequestHelperFactory where
    javaNull = javaNullRecord "AdminConfigurationRequestHelperFactory"

instance JavaEquals AdminConfigurationRequestHelperFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AdminConfigurationRequestHelperFactory where
    (==) = jrecordEquals

instance JavaObjectClass AdminConfigurationRequestHelperFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.AdminConfigurationRequestHelperFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TagHelperFactory.TagHelperFactory) a => JavaFieldOf.JFieldOf n AdminConfigurationRequestHelperFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AdminConfigurationRequestHelperFactory a where
    jfieldOf object = object.logUtil

newRecord_ :: IO AdminConfigurationRequestHelperFactory
newRecord_ = do
    base <- TagHelperFactory.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = AdminConfigurationRequestHelperFactory header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance" (\() -> getInstance_impl this)
    pure this

initFields_ :: AdminConfigurationRequestHelperFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO AdminConfigurationRequestHelperFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AdminConfigurationRequestHelperFactory -> IO ()
init_ this = do
        TagHelperFactory.init_ this.base
        initFields_ this
        pure ()
        pure ()


-- throws LicensingException
getInstance :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> PageContext.PageContext -> IO (Any.Any)
getInstance object_ a1 a2 = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: AdminConfigurationRequestHelperFactory))) () a1 a2

getInstance_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> PageContext.PageContext -> IO (Any.Any)
getInstance_super object_ a1 a2 = (getInstance_impl (javaCast object_ :: AdminConfigurationRequestHelperFactory)) a1 a2

getInstance_impl :: AdminConfigurationRequestHelperFactory -> HashMap.HashMap -> PageContext.PageContext -> IO (Any.Any)
getInstance_impl this hashMap pageContext = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET_INSTANCE) e)
            javaReturn ((javaNull :: JavaObject))
            ) $ do
            javaReturn =<< (fmap jtoObject (AdminConfigurationRequestHelper.new_2 hashMap pageContext))


