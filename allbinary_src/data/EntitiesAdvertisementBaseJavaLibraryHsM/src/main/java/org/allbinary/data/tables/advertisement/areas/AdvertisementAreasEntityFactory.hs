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
-- package org.allbinary.data.tables.advertisement.areas
module AdvertisementAreasEntityFactory where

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
import qualified AdvertisementAreasEntity -- same package or java.lang
import qualified AdvertisementAreasEntityInterface -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data AdvertisementAreasEntityFactory = AdvertisementAreasEntityFactory
    { header_ :: JavaHeader
    }

instance JavaNull AdvertisementAreasEntityFactory where
    javaNull = javaNullRecord "AdvertisementAreasEntityFactory"

instance JavaEquals AdvertisementAreasEntityFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AdvertisementAreasEntityFactory where
    (==) = jrecordEquals

instance JavaObjectClass AdvertisementAreasEntityFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityFactory"

cLASSNAME :: String
cLASSNAME = "org.allbinary.data.tables.AdvertisementEntity"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AdvertisementAreasEntityFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = AdvertisementAreasEntityFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: AdvertisementAreasEntityFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO AdvertisementAreasEntityFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AdvertisementAreasEntityFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getInstance :: IO (AdvertisementAreasEntityInterface.AdvertisementAreasEntityInterface)
getInstance = do
    javaCatchReturn $ do
        logUtil <- (LogUtil.getInstance)
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) "AdvertisementAreasEntityFactory" (jget (commonStrings).gET_INSTANCE) e)
            javaReturn ((javaNull :: AdvertisementAreasEntityInterface.AdvertisementAreasEntityInterface))
            ) $ do
            javaReturn ((javaCast (jio (AdvertisementAreasEntity.new_)) :: AdvertisementAreasEntityInterface.AdvertisementAreasEntityInterface))


