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
-- package org.allbinary.game.score
module NullHighScoresSingletonFactory where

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
import qualified HighScores -- same package or java.lang
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data NullHighScoresSingletonFactory = NullHighScoresSingletonFactory
    { header_ :: JavaHeader
    }

instance JavaNull NullHighScoresSingletonFactory where
    javaNull = javaNullRecord "NullHighScoresSingletonFactory"

instance JavaEquals NullHighScoresSingletonFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NullHighScoresSingletonFactory where
    (==) = jrecordEquals

instance JavaObjectClass NullHighScoresSingletonFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.score.NullHighScoresSingletonFactory"

sINGLETON :: HighScores.HighScores
{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO ((HighScores.new_3 (jget ((jio (CommonStrings.getInstance))).lOADING) "High Scores Not Loaded" (jget ((jio (CommonStrings.getInstance))).pERIODS)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO NullHighScoresSingletonFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = NullHighScoresSingletonFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: NullHighScoresSingletonFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO NullHighScoresSingletonFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NullHighScoresSingletonFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (HighScores.HighScores)
getInstance = do
        jpure (NullHighScoresSingletonFactory.sINGLETON)


