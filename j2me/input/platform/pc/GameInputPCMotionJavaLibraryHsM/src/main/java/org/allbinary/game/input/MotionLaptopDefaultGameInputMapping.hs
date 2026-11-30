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
-- package org.allbinary.game.input
module MotionLaptopDefaultGameInputMapping (module MotionLaptopDefaultGameInputMapping, module PersistentInputMapping) where

import PersistentInputMapping hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15)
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
import qualified PCKeyFactory -- same package or java.lang
import qualified GameKeyFactory -- same package or java.lang
import qualified GamePersistanceStrings -- org.allbinary.game.configuration.persistance.GamePersistanceStrings
import qualified InputToGameKeyMapping -- org.allbinary.game.input.mapping.InputToGameKeyMapping
import qualified PersistentInputMapping -- org.allbinary.game.input.mapping.PersistentInputMapping
import qualified BasicTouchInputFactory -- org.allbinary.input.motion.button.BasicTouchInputFactory
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory

default (Int, Int64, Double)

data MotionLaptopDefaultGameInputMapping = MotionLaptopDefaultGameInputMapping
    { header_ :: JavaHeader
    , base :: PersistentInputMapping.PersistentInputMapping
    }

instance JavaNull MotionLaptopDefaultGameInputMapping where
    javaNull = javaNullRecord "MotionLaptopDefaultGameInputMapping"

instance JavaEquals MotionLaptopDefaultGameInputMapping where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MotionLaptopDefaultGameInputMapping where
    (==) = jrecordEquals

instance JavaObjectClass MotionLaptopDefaultGameInputMapping where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.MotionLaptopDefaultGameInputMapping"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (PersistentInputMapping.PersistentInputMapping) a => JavaFieldOf.JFieldOf n MotionLaptopDefaultGameInputMapping a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO MotionLaptopDefaultGameInputMapping
newRecord_ = do
    base <- PersistentInputMapping.newRecord_
    let header_ = base.header_
    let this = MotionLaptopDefaultGameInputMapping header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: MotionLaptopDefaultGameInputMapping -> IO ()
initFields_ this = do
    pure ()

new_ :: IO MotionLaptopDefaultGameInputMapping
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: MotionLaptopDefaultGameInputMapping -> IO ()
init_ this = do
        PersistentInputMapping.init_1 this.base (jget ((jio (GamePersistanceStrings.getInstance))).dEFAULT_INPUT_MAPPING_RECORD_ID)
        initFields_ this
        pure () -- super(...) is in the record above
        pcKeyFactory <- (PCKeyFactory.getInstance)
        inputToGameKeyMapping <- (PersistentInputMapping.getInputMapping this)
        gameKeyFactory <- (GameKeyFactory.getInstance)
        touchMotionGestureFactory <- (TouchMotionGestureFactory.getInstance)
        basicTouchInputFactory <- (BasicTouchInputFactory.getInstance)
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).fIRE)) (javaCast (jget (pcKeyFactory).eNTER)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM1)) (javaCast (jget (pcKeyFactory).fOUR)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM1)) (javaCast (jget (pcKeyFactory)._P)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM1)) (javaCast (jget (pcKeyFactory).p)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).uP)) (javaCast (jget (pcKeyFactory).dPAD_UP)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).dOWN)) (javaCast (jget (pcKeyFactory).dPAD_DOWN)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEFT)) (javaCast (jget (pcKeyFactory).dPAD_LEFT)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).rIGHT)) (javaCast (jget (pcKeyFactory).dPAD_RIGHT)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM7)) (javaCast (jget (pcKeyFactory)._Y)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM9)) (javaCast (jget (pcKeyFactory)._I)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).uP)) (javaCast (jget (pcKeyFactory)._U)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEFT)) (javaCast (jget (pcKeyFactory)._H)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).rIGHT)) (javaCast (jget (pcKeyFactory)._J)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).dOWN)) (javaCast (jget (pcKeyFactory)._N)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM5)) (javaCast (jget (pcKeyFactory)._M)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM7)) (javaCast (jget (pcKeyFactory).y)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM9)) (javaCast (jget (pcKeyFactory).i)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).uP)) (javaCast (jget (pcKeyFactory).u)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEFT)) (javaCast (jget (pcKeyFactory).h)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).rIGHT)) (javaCast (jget (pcKeyFactory).j)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).dOWN)) (javaCast (jget (pcKeyFactory).n)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM5)) (javaCast (jget (pcKeyFactory).m)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM7)) (javaCast (jget (pcKeyFactory)._Q)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM9)) (javaCast (jget (pcKeyFactory)._E)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).uP)) (javaCast (jget (pcKeyFactory)._W)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEFT)) (javaCast (jget (pcKeyFactory)._A)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).rIGHT)) (javaCast (jget (pcKeyFactory)._D)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).dOWN)) (javaCast (jget (pcKeyFactory)._S)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM5)) (javaCast (jget (pcKeyFactory)._X)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM7)) (javaCast (jget (pcKeyFactory).q)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM9)) (javaCast (jget (pcKeyFactory).e)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).uP)) (javaCast (jget (pcKeyFactory).w)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEFT)) (javaCast (jget (pcKeyFactory).a)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).rIGHT)) (javaCast (jget (pcKeyFactory).d)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).dOWN)) (javaCast (jget (pcKeyFactory).s)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM5)) (javaCast (jget (pcKeyFactory).x)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).uP)) (javaCast (jget (touchMotionGestureFactory).uP)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).dOWN)) (javaCast (jget (touchMotionGestureFactory).dOWN)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEFT)) (javaCast (jget (touchMotionGestureFactory).lEFT)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).rIGHT)) (javaCast (jget (touchMotionGestureFactory).rIGHT)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).uP)) (javaCast (jget (basicTouchInputFactory).uP)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEFT)) (javaCast (jget (basicTouchInputFactory).lEFT)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).rIGHT)) (javaCast (jget (basicTouchInputFactory).rIGHT)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).dOWN)) (javaCast (jget (basicTouchInputFactory).dOWN)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM0)) (javaCast (jget (basicTouchInputFactory).sPECIAL_BUTTON_FIVE)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM7)) (javaCast (jget (basicTouchInputFactory).sPECIAL_BUTTON_FOUR)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM9)) (javaCast (jget (basicTouchInputFactory).sPECIAL_BUTTON_THREE)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM1)) (javaCast (jget (basicTouchInputFactory).sPECIAL_BUTTON_TWO)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM3)) (javaCast (jget (basicTouchInputFactory).sPECIAL_BUTTON_ONE)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM2)) (javaCast (jget (basicTouchInputFactory).sPECIAL_BUTTON_SIX)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM3)) (javaCast (jget (pcKeyFactory).tHREE)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM0)) (javaCast (jget (pcKeyFactory).zERO)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM0)) (javaCast (jget (pcKeyFactory).oNE)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM0)) (javaCast (jget (pcKeyFactory).sPACE)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_POUND)) (javaCast (jget (pcKeyFactory).dEL)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_POUND)) (javaCast (jget (pcKeyFactory).tWO)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_STAR)) (javaCast (jget (pcKeyFactory).eSCAPE)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_STAR)) (javaCast (jget (pcKeyFactory).sTAR)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEVEL_DOWN)) (javaCast (jget (pcKeyFactory).cOMMA)))
        Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEVEL_UP)) (javaCast (jget (pcKeyFactory).pERIOD)))
        pure ()


