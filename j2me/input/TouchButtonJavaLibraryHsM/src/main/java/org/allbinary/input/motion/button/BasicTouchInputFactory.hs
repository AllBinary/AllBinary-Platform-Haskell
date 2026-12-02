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
-- package org.allbinary.input.motion.button
module BasicTouchInputFactory where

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
import qualified TouchButtonInput -- same package or java.lang
import qualified InputMapping -- same package or java.lang
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified InputToGameKeyMapping -- org.allbinary.game.input.mapping.InputToGameKeyMapping
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data BasicTouchInputFactory = BasicTouchInputFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , sPECIAL_BUTTON_SEVEN_TESTING_ONLY :: IORef (TouchButtonInput.TouchButtonInput)
    , sPECIAL_BUTTON_EIGHT_TESTING_ONLY :: IORef (TouchButtonInput.TouchButtonInput)
    , sPECIAL_BUTTON_SIX :: IORef (TouchButtonInput.TouchButtonInput)
    , sPECIAL_BUTTON_FIVE :: IORef (TouchButtonInput.TouchButtonInput)
    , sPECIAL_BUTTON_FOUR :: IORef (TouchButtonInput.TouchButtonInput)
    , sPECIAL_BUTTON_THREE :: IORef (TouchButtonInput.TouchButtonInput)
    , sPECIAL_BUTTON_TWO :: IORef (TouchButtonInput.TouchButtonInput)
    , sPECIAL_BUTTON_ONE :: IORef (TouchButtonInput.TouchButtonInput)
    , uP :: IORef (TouchButtonInput.TouchButtonInput)
    , lEFT :: IORef (TouchButtonInput.TouchButtonInput)
    , rIGHT :: IORef (TouchButtonInput.TouchButtonInput)
    , dOWN :: IORef (TouchButtonInput.TouchButtonInput)
    , nONE :: IORef (TouchButtonInput.TouchButtonInput)
    , initialized :: IORef (Bool)
    , list :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull BasicTouchInputFactory where
    javaNull = javaNullRecord "BasicTouchInputFactory"

instance JavaEquals BasicTouchInputFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasicTouchInputFactory where
    (==) = jrecordEquals

instance JavaObjectClass BasicTouchInputFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.button.BasicTouchInputFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BasicTouchInputFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "sPECIAL_BUTTON_SEVEN_TESTING_ONLY" BasicTouchInputFactory a where
    jfieldOf object = object.sPECIAL_BUTTON_SEVEN_TESTING_ONLY

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "sPECIAL_BUTTON_EIGHT_TESTING_ONLY" BasicTouchInputFactory a where
    jfieldOf object = object.sPECIAL_BUTTON_EIGHT_TESTING_ONLY

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "sPECIAL_BUTTON_SIX" BasicTouchInputFactory a where
    jfieldOf object = object.sPECIAL_BUTTON_SIX

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "sPECIAL_BUTTON_FIVE" BasicTouchInputFactory a where
    jfieldOf object = object.sPECIAL_BUTTON_FIVE

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "sPECIAL_BUTTON_FOUR" BasicTouchInputFactory a where
    jfieldOf object = object.sPECIAL_BUTTON_FOUR

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "sPECIAL_BUTTON_THREE" BasicTouchInputFactory a where
    jfieldOf object = object.sPECIAL_BUTTON_THREE

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "sPECIAL_BUTTON_TWO" BasicTouchInputFactory a where
    jfieldOf object = object.sPECIAL_BUTTON_TWO

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "sPECIAL_BUTTON_ONE" BasicTouchInputFactory a where
    jfieldOf object = object.sPECIAL_BUTTON_ONE

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "uP" BasicTouchInputFactory a where
    jfieldOf object = object.uP

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "lEFT" BasicTouchInputFactory a where
    jfieldOf object = object.lEFT

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "rIGHT" BasicTouchInputFactory a where
    jfieldOf object = object.rIGHT

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "dOWN" BasicTouchInputFactory a where
    jfieldOf object = object.dOWN

instance (a ~ (TouchButtonInput.TouchButtonInput)) => JavaFieldOf.JFieldOf "nONE" BasicTouchInputFactory a where
    jfieldOf object = object.nONE

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialized" BasicTouchInputFactory a where
    jfieldOf object = object.initialized

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "list" BasicTouchInputFactory a where
    jfieldOf object = object.list

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO BasicTouchInputFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    sPECIAL_BUTTON_SEVEN_TESTING_ONLY <- newIORef javaNull
    sPECIAL_BUTTON_EIGHT_TESTING_ONLY <- newIORef javaNull
    sPECIAL_BUTTON_SIX <- newIORef javaNull
    sPECIAL_BUTTON_FIVE <- newIORef javaNull
    sPECIAL_BUTTON_FOUR <- newIORef javaNull
    sPECIAL_BUTTON_THREE <- newIORef javaNull
    sPECIAL_BUTTON_TWO <- newIORef javaNull
    sPECIAL_BUTTON_ONE <- newIORef javaNull
    uP <- newIORef javaNull
    lEFT <- newIORef javaNull
    rIGHT <- newIORef javaNull
    dOWN <- newIORef javaNull
    nONE <- newIORef javaNull
    initialized <- newIORef False
    list <- newIORef javaNull
    let this = BasicTouchInputFactory header_ logUtil sPECIAL_BUTTON_SEVEN_TESTING_ONLY sPECIAL_BUTTON_EIGHT_TESTING_ONLY sPECIAL_BUTTON_SIX sPECIAL_BUTTON_FIVE sPECIAL_BUTTON_FOUR sPECIAL_BUTTON_THREE sPECIAL_BUTTON_TWO sPECIAL_BUTTON_ONE uP lEFT rIGHT dOWN nONE initialized list
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "updateAll" (\() -> updateAll_impl this)
    jregisterMethod header_ "updateAllFromList" (\() -> updateAllFromList_impl this)
    jregisterMethod header_ "getList" (\() -> getList_impl this)
    pure this

initFields_ :: BasicTouchInputFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.initialized (False)
    jset this.list =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()


getInstance :: IO (BasicTouchInputFactory)
getInstance = do
        readIORef BasicTouchInputFactory.instance_ >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (new_))
            jset BasicTouchInputFactory.instance_ (assignedValue)
        jpure ((javaCast (jget BasicTouchInputFactory.instance_) :: BasicTouchInputFactory))

new_ :: IO BasicTouchInputFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BasicTouchInputFactory -> IO ()
init_ this = do
        initFields_ this
        mAX <- jpure ((jget ((jio (InputFactory.getInstance))).mAX))
        assignedValue <- (TouchButtonInput.new_2 (mAX - 41) "Button 7 - Testing Only May Cross Over Key Values")
        jset (this).sPECIAL_BUTTON_SEVEN_TESTING_ONLY (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 42) "Button 8 - Testing Only May Cross Over Key Values")
        jset (this).sPECIAL_BUTTON_EIGHT_TESTING_ONLY (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 30) "Button 6")
        jset (this).sPECIAL_BUTTON_SIX (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 31) "Button 5")
        jset (this).sPECIAL_BUTTON_FIVE (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 32) "Button 4")
        jset (this).sPECIAL_BUTTON_FOUR (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 33) "Button 3")
        jset (this).sPECIAL_BUTTON_THREE (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 34) "Button 2")
        jset (this).sPECIAL_BUTTON_TWO (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 35) "Button 1")
        jset (this).sPECIAL_BUTTON_ONE (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 36) "Up Button")
        jset (this).uP (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 37) "Left Button")
        jset (this).lEFT (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 38) "Right Button")
        jset (this).rIGHT (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 39) "Down Button")
        jset (this).dOWN (assignedValue)
        assignedValue <- (TouchButtonInput.new_2 (mAX - 40) "No Button")
        jset (this).nONE (assignedValue)
        pure ()


init :: (JavaObjectClass this_) => this_ -> InputToGameKeyMapping.InputToGameKeyMapping -> IO (())
init object_ a1 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: BasicTouchInputFactory))) () a1

init_super :: (JavaObjectClass this_) => this_ -> InputToGameKeyMapping.InputToGameKeyMapping -> IO (())
init_super object_ a1 = (init_impl (javaCast object_ :: BasicTouchInputFactory)) a1

init_impl :: BasicTouchInputFactory -> InputToGameKeyMapping.InputToGameKeyMapping -> IO (())
init_impl this inputToGameKeyMapping = do
        readIORef (this).initialized >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (this).initialized (True)
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).uP))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).lEFT))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).rIGHT))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).dOWN))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).sPECIAL_BUTTON_TWO))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).sPECIAL_BUTTON_FOUR))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).sPECIAL_BUTTON_THREE))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).sPECIAL_BUTTON_ONE))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).sPECIAL_BUTTON_FIVE))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).sPECIAL_BUTTON_SIX))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).sPECIAL_BUTTON_SIX))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).sPECIAL_BUTTON_SEVEN_TESTING_ONLY))
            Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget (this).sPECIAL_BUTTON_EIGHT_TESTING_ONLY))
            Control.Monad.void (BasicTouchInputFactory.updateAllFromList this (jget (this).list) inputToGameKeyMapping)
        pure ()


updateAll :: (JavaObjectClass this_) => this_ -> InputToGameKeyMapping.InputToGameKeyMapping -> IO (())
updateAll object_ a1 = jmethod object_ "updateAll" (\() -> (updateAll_impl (javaCast object_ :: BasicTouchInputFactory))) () a1

updateAll_super :: (JavaObjectClass this_) => this_ -> InputToGameKeyMapping.InputToGameKeyMapping -> IO (())
updateAll_super object_ a1 = (updateAll_impl (javaCast object_ :: BasicTouchInputFactory)) a1

updateAll_impl :: BasicTouchInputFactory -> InputToGameKeyMapping.InputToGameKeyMapping -> IO (())
updateAll_impl this inputToGameKeyMapping = do
        Control.Monad.void (BasicTouchInputFactory.updateAllFromList this (jget (this).list) inputToGameKeyMapping)
        pure ()


updateAllFromList :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> InputToGameKeyMapping.InputToGameKeyMapping -> IO (())
updateAllFromList object_ a1 a2 = jmethod object_ "updateAllFromList" (\() -> (updateAllFromList_impl (javaCast object_ :: BasicTouchInputFactory))) () a1 a2

updateAllFromList_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> InputToGameKeyMapping.InputToGameKeyMapping -> IO (())
updateAllFromList_super object_ a1 a2 = (updateAllFromList_impl (javaCast object_ :: BasicTouchInputFactory)) a1 a2

updateAllFromList_impl :: BasicTouchInputFactory -> BasicArrayList.BasicArrayList -> InputToGameKeyMapping.InputToGameKeyMapping -> IO (())
updateAllFromList_impl this list inputToGameKeyMapping = do
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jio (CommonLabels.getInstance))).sTART_LABEL)))) (jio (BasicArrayList.size list))))))) this "updateAll")
        touchButtonInput <- newIORef =<< jpure (javaNull)
        forM_ [((jio (BasicArrayList.size list)) - 1), ((jio (BasicArrayList.size list)) - 1) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
            jset touchButtonInput ((javaCast (jindex ((jget (list).objectArray)) (index)) :: TouchButtonInput.TouchButtonInput))
            Control.Monad.void (TouchButtonInput.update ((jget touchButtonInput)) inputToGameKeyMapping)
        pure ()


getList :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getList object_ = jmethod object_ "getList" (\() -> (getList_impl (javaCast object_ :: BasicTouchInputFactory))) ()

getList_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getList_super object_ = (getList_impl (javaCast object_ :: BasicTouchInputFactory))

getList_impl :: BasicTouchInputFactory -> IO (BasicArrayList.BasicArrayList)
getList_impl this = do
        jpure ((jget (this).list))


