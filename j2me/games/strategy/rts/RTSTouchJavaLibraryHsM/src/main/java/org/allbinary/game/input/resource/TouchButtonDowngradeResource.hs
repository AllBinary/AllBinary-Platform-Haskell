{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2007 AllBinary 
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
-- package org.allbinary.game.input.resource
module TouchButtonDowngradeResource (module TouchButtonDowngradeResource, module TouchButtonResource) where

import TouchButtonResource hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_)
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
import qualified TouchButtonBlankResource -- org.allbinary.input.motion.button.TouchButtonBlankResource
import qualified TouchButtonResource -- org.allbinary.input.motion.button.TouchButtonResource

default (Int, Int64, Double)

data TouchButtonDowngradeResource = TouchButtonDowngradeResource
    { header_ :: JavaHeader
    , base :: TouchButtonResource.TouchButtonResource
    }

instance JavaNull TouchButtonDowngradeResource where
    javaNull = javaNullRecord "TouchButtonDowngradeResource"

instance JavaEquals TouchButtonDowngradeResource where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TouchButtonDowngradeResource where
    (==) = jrecordEquals

instance JavaObjectClass TouchButtonDowngradeResource where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.resource.TouchButtonDowngradeResource"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TouchButtonResource.TouchButtonResource) a => JavaFieldOf.JFieldOf n TouchButtonDowngradeResource a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: TouchButtonResource.TouchButtonResource
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: TouchButtonResource.TouchButtonResource) (new_)))

newRecord_ :: IO TouchButtonDowngradeResource
newRecord_ = do
    base <- TouchButtonResource.newRecord_
    let header_ = base.header_
    let this = TouchButtonDowngradeResource header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: TouchButtonDowngradeResource -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (TouchButtonResource.TouchButtonResource)
getInstance = do
        jpure (TouchButtonDowngradeResource.instance_)

new_ :: IO TouchButtonDowngradeResource
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TouchButtonDowngradeResource -> IO ()
init_ this = do
        TouchButtonResource.init_2 this.base ("/touch_button_downgrade_64_by_64.png") ("/touch_button_downgrade_hint_64_by_64.png")
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


