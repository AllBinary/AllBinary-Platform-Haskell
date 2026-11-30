{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2006 AllBinary 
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
-- package org.allbinary.game.rts.technology
module RepairTechnology where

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
import qualified UnitTechnologySingletonFactory -- same package or java.lang
import qualified RTSInterface -- org.allbinary.game.layer.RTSInterface

default (Int, Int64, Double)

-- implements RTSInterface
data RepairTechnology = RepairTechnology
    { header_ :: JavaHeader
    , level :: IORef (Int)
    , maxLevel :: IORef (Int)
    }

instance JavaNull RepairTechnology where
    javaNull = javaNullRecord "RepairTechnology"

instance JavaEquals RepairTechnology where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq RepairTechnology where
    (==) = jrecordEquals

instance JavaObjectClass RepairTechnology where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.rts.technology.RepairTechnology"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "level" RepairTechnology a where
    jfieldOf object = object.level

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "maxLevel" RepairTechnology a where
    jfieldOf object = object.maxLevel

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO RepairTechnology
newRecord_ = do
    header_ <- newJavaHeader
    level <- newIORef 0
    maxLevel <- newIORef 0
    let this = RepairTechnology header_ level maxLevel
    jregisterLevel header_ this
    RTSInterface.registerInterface_ header_
    jregisterMethod header_ "isCompleted" (\() -> isCompleted_impl this)
    jregisterMethod header_ "getPercentComplete" (\() -> getPercentComplete_impl this)
    jregisterMethod header_ "getLevel" (\() -> getLevel_impl this)
    jregisterMethod header_ "getMaxLevel" (\() -> getMaxLevel_impl this)
    jregisterMethod header_ "getCost" (\() -> getCost_impl this)
    jregisterMethod header_ "downgrade" (\() -> downgrade_impl this)
    jregisterMethod header_ "getDowngradeCost" (\() -> getDowngradeCost_impl this)
    jregisterMethod header_ "isDowngradeable" (\() -> isDowngradeable_impl this)
    jregisterMethod header_ "getUpgradeCost" (\() -> getUpgradeCost_impl this)
    jregisterMethod header_ "isUpgradeable" (\() -> isUpgradeable_impl this)
    jregisterMethod header_ "upgrade" (\() -> upgrade_impl this)
    jregisterMethod header_ "isSelfUpgradeable" (\() -> isSelfUpgradeable_impl this)
    pure this

initFields_ :: RepairTechnology -> IO ()
initFields_ this = do
    pure ()

new_1 :: Int -> IO RepairTechnology
new_1 maxLevel = do
    this <- newRecord_
    init_1 this maxLevel
    pure this

init_1 :: RepairTechnology -> Int -> IO ()
init_1 this maxLevel = do
        initFields_ this
        jset (this).maxLevel (maxLevel)
        pure ()


isCompleted :: (JavaObjectClass this_) => this_ -> IO (Bool)
isCompleted object_ = jmethod object_ "isCompleted" (\() -> (isCompleted_impl (javaCast object_ :: RepairTechnology))) ()

isCompleted_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isCompleted_super object_ = (isCompleted_impl (javaCast object_ :: RepairTechnology))

isCompleted_impl :: RepairTechnology -> IO (Bool)
isCompleted_impl this = do
        jpure (False)


getPercentComplete :: (JavaObjectClass this_) => this_ -> IO (Int)
getPercentComplete object_ = jmethod object_ "getPercentComplete" (\() -> (getPercentComplete_impl (javaCast object_ :: RepairTechnology))) ()

getPercentComplete_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getPercentComplete_super object_ = (getPercentComplete_impl (javaCast object_ :: RepairTechnology))

getPercentComplete_impl :: RepairTechnology -> IO (Int)
getPercentComplete_impl this = do
        jpure (0)


getLevel :: (JavaObjectClass this_) => this_ -> IO (Int)
getLevel object_ = jmethod object_ "getLevel" (\() -> (getLevel_impl (javaCast object_ :: RepairTechnology))) ()

getLevel_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getLevel_super object_ = (getLevel_impl (javaCast object_ :: RepairTechnology))

getLevel_impl :: RepairTechnology -> IO (Int)
getLevel_impl this = do
        jpure ((jget (this).level))


getMaxLevel :: (JavaObjectClass this_) => this_ -> IO (Int)
getMaxLevel object_ = jmethod object_ "getMaxLevel" (\() -> (getMaxLevel_impl (javaCast object_ :: RepairTechnology))) ()

getMaxLevel_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getMaxLevel_super object_ = (getMaxLevel_impl (javaCast object_ :: RepairTechnology))

getMaxLevel_impl :: RepairTechnology -> IO (Int)
getMaxLevel_impl this = do
        jpure ((jget (this).maxLevel))


getCost :: (JavaObjectClass this_) => this_ -> IO (Int)
getCost object_ = jmethod object_ "getCost" (\() -> (getCost_impl (javaCast object_ :: RepairTechnology))) ()

getCost_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getCost_super object_ = (getCost_impl (javaCast object_ :: RepairTechnology))

getCost_impl :: RepairTechnology -> IO (Int)
getCost_impl this = do
        jpure (0)


downgrade :: (JavaObjectClass this_) => this_ -> IO (())
downgrade object_ = jmethod object_ "downgrade" (\() -> (downgrade_impl (javaCast object_ :: RepairTechnology))) ()

downgrade_super :: (JavaObjectClass this_) => this_ -> IO (())
downgrade_super object_ = (downgrade_impl (javaCast object_ :: RepairTechnology))

downgrade_impl :: RepairTechnology -> IO (())
downgrade_impl this = do
        pure ()


getDowngradeCost :: (JavaObjectClass this_) => this_ -> IO (Int)
getDowngradeCost object_ = jmethod object_ "getDowngradeCost" (\() -> (getDowngradeCost_impl (javaCast object_ :: RepairTechnology))) ()

getDowngradeCost_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getDowngradeCost_super object_ = (getDowngradeCost_impl (javaCast object_ :: RepairTechnology))

getDowngradeCost_impl :: RepairTechnology -> IO (Int)
getDowngradeCost_impl this = do
        jpure (0)


isDowngradeable :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDowngradeable object_ = jmethod object_ "isDowngradeable" (\() -> (isDowngradeable_impl (javaCast object_ :: RepairTechnology))) ()

isDowngradeable_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDowngradeable_super object_ = (isDowngradeable_impl (javaCast object_ :: RepairTechnology))

isDowngradeable_impl :: RepairTechnology -> IO (Bool)
isDowngradeable_impl this = do
        jpure (False)


getUpgradeCost :: (JavaObjectClass this_) => this_ -> IO (Int)
getUpgradeCost object_ = jmethod object_ "getUpgradeCost" (\() -> (getUpgradeCost_impl (javaCast object_ :: RepairTechnology))) ()

getUpgradeCost_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getUpgradeCost_super object_ = (getUpgradeCost_impl (javaCast object_ :: RepairTechnology))

getUpgradeCost_impl :: RepairTechnology -> IO (Int)
getUpgradeCost_impl this = do
        jpure (((((jio (RepairTechnology.getLevel this)) * (jio (RepairTechnology.getLevel this)))) * 1000))


isUpgradeable :: (JavaObjectClass this_) => this_ -> IO (Bool)
isUpgradeable object_ = jmethod object_ "isUpgradeable" (\() -> (isUpgradeable_impl (javaCast object_ :: RepairTechnology))) ()

isUpgradeable_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isUpgradeable_super object_ = (isUpgradeable_impl (javaCast object_ :: RepairTechnology))

isUpgradeable_impl :: RepairTechnology -> IO (Bool)
isUpgradeable_impl this = do
    javaCatchReturn $ do
        if ((jio (RepairTechnology.getLevel this)) < (jio (RepairTechnology.getMaxLevel this))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


upgrade :: (JavaObjectClass this_) => this_ -> IO (())
upgrade object_ = jmethod object_ "upgrade" (\() -> (upgrade_impl (javaCast object_ :: RepairTechnology))) ()

upgrade_super :: (JavaObjectClass this_) => this_ -> IO (())
upgrade_super object_ = (upgrade_impl (javaCast object_ :: RepairTechnology))

upgrade_impl :: RepairTechnology -> IO (())
upgrade_impl this = do
        jset (this).level ((jget (this).level) + 1)
        unitTechnologySingletonFactory <- (UnitTechnologySingletonFactory.getInstance)
        Control.Monad.void (UnitTechnologySingletonFactory.setRepair unitTechnologySingletonFactory ((jio (UnitTechnologySingletonFactory.getRepair unitTechnologySingletonFactory)) + (((jio (RepairTechnology.getLevel this)) * 10))))
        pure ()


isSelfUpgradeable :: (JavaObjectClass this_) => this_ -> IO (Bool)
isSelfUpgradeable object_ = jmethod object_ "isSelfUpgradeable" (\() -> (isSelfUpgradeable_impl (javaCast object_ :: RepairTechnology))) ()

isSelfUpgradeable_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isSelfUpgradeable_super object_ = (isSelfUpgradeable_impl (javaCast object_ :: RepairTechnology))

isSelfUpgradeable_impl :: RepairTechnology -> IO (Bool)
isSelfUpgradeable_impl this = do
        jpure (False)


