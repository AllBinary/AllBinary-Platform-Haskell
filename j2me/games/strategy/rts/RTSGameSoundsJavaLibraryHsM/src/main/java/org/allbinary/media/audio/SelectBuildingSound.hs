{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2002 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot  
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module SelectBuildingSound (module SelectBuildingSound, module CompositeSound) where

import CompositeSound hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, soundInterface)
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
import qualified CompositeSound -- org.allbinary.media.audio.CompositeSound
import qualified Sound -- org.allbinary.media.audio.Sound

default (Int, Int64, Double)

data SelectBuildingSound = SelectBuildingSound
    { header_ :: JavaHeader
    , base :: CompositeSound.CompositeSound
    }

instance JavaNull SelectBuildingSound where
    javaNull = javaNullRecord "SelectBuildingSound"

instance JavaEquals SelectBuildingSound where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SelectBuildingSound where
    (==) = jrecordEquals

instance JavaObjectClass SelectBuildingSound where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.SelectBuildingSound"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CompositeSound.CompositeSound) a => JavaFieldOf.JFieldOf n SelectBuildingSound a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

soundInterface :: IORef (Sound.Sound)
{-# NOINLINE soundInterface #-}
soundInterface = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: Sound.Sound) (new_)) >>= newIORef)

newRecord_ :: IO SelectBuildingSound
newRecord_ = do
    base <- CompositeSound.newRecord_
    let header_ = base.header_
    let this = SelectBuildingSound header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: SelectBuildingSound -> IO ()
initFields_ this = do
    pure ()

new_ :: IO SelectBuildingSound
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: SelectBuildingSound -> IO ()
init_ this = do
        CompositeSound.init_1 this.base ("resource:/wav/select_building.wav")
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


getInstance :: IO (Sound.Sound)
getInstance = do
        jpure ((jget SelectBuildingSound.soundInterface))


