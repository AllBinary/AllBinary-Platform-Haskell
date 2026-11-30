{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.displayable.canvas
module NullDisplayable (module NullDisplayable, module Canvas) where

import Canvas hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, paint, paint_super, paint_impl, sINGLETON, baseGameStatistics)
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
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified BaseGameStatistics -- org.allbinary.canvas.BaseGameStatistics
import qualified GameStatisticsFactory -- org.allbinary.canvas.GameStatisticsFactory

default (Int, Int64, Double)

data NullDisplayable = NullDisplayable
    { header_ :: JavaHeader
    , base :: Canvas.Canvas
    , baseGameStatistics :: IORef (BaseGameStatistics.BaseGameStatistics)
    }

instance JavaNull NullDisplayable where
    javaNull = javaNullRecord "NullDisplayable"

instance JavaEquals NullDisplayable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NullDisplayable where
    (==) = jrecordEquals

instance JavaObjectClass NullDisplayable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.displayable.canvas.NullDisplayable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Canvas.Canvas) a => JavaFieldOf.JFieldOf n NullDisplayable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BaseGameStatistics.BaseGameStatistics)) => JavaFieldOf.JFieldOf "baseGameStatistics" NullDisplayable a where
    jfieldOf object = object.baseGameStatistics

sINGLETON :: NullDisplayable
{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO ((new_))

newRecord_ :: IO NullDisplayable
newRecord_ = do
    base <- Canvas.newRecord_
    let header_ = base.header_
    baseGameStatistics <- newIORef javaNull
    let this = NullDisplayable header_ base baseGameStatistics
    jregisterLevel header_ this
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: NullDisplayable -> IO ()
initFields_ this = do
    jset this.baseGameStatistics =<< (fmap (\value_ -> javaCast value_ :: BaseGameStatistics.BaseGameStatistics) (GameStatisticsFactory.getInstance))
    pure ()


getInstance :: IO (NullDisplayable)
getInstance = do
        jpure (NullDisplayable.sINGLETON)

new_ :: IO NullDisplayable
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NullDisplayable -> IO ()
init_ this = do
        Canvas.init_ this.base
        initFields_ this
        pure ()
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint object_ a1 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: NullDisplayable))) () a1

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint_super object_ a1 = (paint_impl (javaCast object_ :: NullDisplayable)) a1

paint_impl :: NullDisplayable -> Graphics.Graphics -> IO (())
paint_impl this graphics = do
        Control.Monad.void (BaseGameStatistics.nextRefresh ((jget (this).baseGameStatistics)))
        pure ()


