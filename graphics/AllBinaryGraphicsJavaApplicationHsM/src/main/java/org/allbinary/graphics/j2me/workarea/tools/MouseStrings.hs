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
-- package org.allbinary.graphics.j2me.workarea.tools
module MouseStrings where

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
import qualified CommonSeps -- org.allbinary.string.CommonSeps

default (Int, Int64, Double)

data MouseStrings = MouseStrings
    { header_ :: JavaHeader
    , mOUSE_PRESSED :: IORef (String)
    , mOUSE_RELEASED :: IORef (String)
    , mOUSE_CLICKED :: IORef (String)
    , mOUSE_DRAGGED :: IORef (String)
    , mOUSE_MOVED :: IORef (String)
    , mOUSE_PRESSED_LABEL :: IORef (String)
    , mOUSE_RELEASED_LABEL :: IORef (String)
    , mOUSE_CLICKED_LABEL :: IORef (String)
    , mOUSE_DRAGGED_LABEL :: IORef (String)
    , mOUSE_MOVED_LABEL :: IORef (String)
    }

instance JavaNull MouseStrings where
    javaNull = javaNullRecord "MouseStrings"

instance JavaEquals MouseStrings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MouseStrings where
    (==) = jrecordEquals

instance JavaObjectClass MouseStrings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.j2me.workarea.tools.MouseStrings"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_PRESSED" MouseStrings a where
    jfieldOf object = object.mOUSE_PRESSED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_RELEASED" MouseStrings a where
    jfieldOf object = object.mOUSE_RELEASED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_CLICKED" MouseStrings a where
    jfieldOf object = object.mOUSE_CLICKED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_DRAGGED" MouseStrings a where
    jfieldOf object = object.mOUSE_DRAGGED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_MOVED" MouseStrings a where
    jfieldOf object = object.mOUSE_MOVED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_PRESSED_LABEL" MouseStrings a where
    jfieldOf object = object.mOUSE_PRESSED_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_RELEASED_LABEL" MouseStrings a where
    jfieldOf object = object.mOUSE_RELEASED_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_CLICKED_LABEL" MouseStrings a where
    jfieldOf object = object.mOUSE_CLICKED_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_DRAGGED_LABEL" MouseStrings a where
    jfieldOf object = object.mOUSE_DRAGGED_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mOUSE_MOVED_LABEL" MouseStrings a where
    jfieldOf object = object.mOUSE_MOVED_LABEL

instance_ :: MouseStrings
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MouseStrings
newRecord_ = do
    header_ <- newJavaHeader
    mOUSE_PRESSED <- newIORef ""
    mOUSE_RELEASED <- newIORef ""
    mOUSE_CLICKED <- newIORef ""
    mOUSE_DRAGGED <- newIORef ""
    mOUSE_MOVED <- newIORef ""
    mOUSE_PRESSED_LABEL <- newIORef ""
    mOUSE_RELEASED_LABEL <- newIORef ""
    mOUSE_CLICKED_LABEL <- newIORef ""
    mOUSE_DRAGGED_LABEL <- newIORef ""
    mOUSE_MOVED_LABEL <- newIORef ""
    let this = MouseStrings header_ mOUSE_PRESSED mOUSE_RELEASED mOUSE_CLICKED mOUSE_DRAGGED mOUSE_MOVED mOUSE_PRESSED_LABEL mOUSE_RELEASED_LABEL mOUSE_CLICKED_LABEL mOUSE_DRAGGED_LABEL mOUSE_MOVED_LABEL
    jregisterLevel header_ this
    pure this

initFields_ :: MouseStrings -> IO ()
initFields_ this = do
    jset this.mOUSE_PRESSED ("mousePressed")
    jset this.mOUSE_RELEASED ("mouseReleased")
    jset this.mOUSE_CLICKED ("mouseClicked")
    jset this.mOUSE_DRAGGED ("mouseDragged")
    jset this.mOUSE_MOVED ("mouseMoved")
    jset this.mOUSE_PRESSED_LABEL (("MousePressed" ++ (jget ((jio (CommonSeps.getInstance))).cOLON_SEP)))
    jset this.mOUSE_RELEASED_LABEL (("MouseReleased" ++ (jget ((jio (CommonSeps.getInstance))).cOLON_SEP)))
    jset this.mOUSE_CLICKED_LABEL (("MouseClicked" ++ (jget ((jio (CommonSeps.getInstance))).cOLON_SEP)))
    jset this.mOUSE_DRAGGED_LABEL (("MouseDragged" ++ (jget ((jio (CommonSeps.getInstance))).cOLON_SEP)))
    jset this.mOUSE_MOVED_LABEL (("MouseMoved" ++ (jget ((jio (CommonSeps.getInstance))).cOLON_SEP)))
    pure ()

new_ :: IO MouseStrings
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: MouseStrings -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (MouseStrings)
getInstance = do
        jpure (MouseStrings.instance_)


