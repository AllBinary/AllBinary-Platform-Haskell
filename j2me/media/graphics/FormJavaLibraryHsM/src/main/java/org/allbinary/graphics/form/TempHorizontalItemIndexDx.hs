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
-- package org.allbinary.graphics.form
module TempHorizontalItemIndexDx (module TempHorizontalItemIndexDx, module ItemIndexDx) where

import ItemIndexDx hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getDx, getDx_super, getDx_impl, scrollCurrentSelectionForm)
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
import qualified ScrollCurrentSelectionForm -- same package or java.lang
import qualified ABCustomItem -- org.allbinary.graphics.form.item.ABCustomItem
import qualified ItemIndexDx

default (Int, Int64, Double)

data TempHorizontalItemIndexDx = TempHorizontalItemIndexDx
    { header_ :: JavaHeader
    , base :: ItemIndexDx.ItemIndexDx
    , scrollCurrentSelectionForm :: IORef (ScrollCurrentSelectionForm.ScrollCurrentSelectionForm)
    }

instance JavaNull TempHorizontalItemIndexDx where
    javaNull = javaNullRecord "TempHorizontalItemIndexDx"

instance JavaEquals TempHorizontalItemIndexDx where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TempHorizontalItemIndexDx where
    (==) = jrecordEquals

instance JavaObjectClass TempHorizontalItemIndexDx where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.form.TempHorizontalItemIndexDx"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ItemIndexDx.ItemIndexDx) a => JavaFieldOf.JFieldOf n TempHorizontalItemIndexDx a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (ScrollCurrentSelectionForm.ScrollCurrentSelectionForm)) => JavaFieldOf.JFieldOf "scrollCurrentSelectionForm" TempHorizontalItemIndexDx a where
    jfieldOf object = object.scrollCurrentSelectionForm

newRecord_ :: IO TempHorizontalItemIndexDx
newRecord_ = do
    base <- ItemIndexDx.newRecord_
    let header_ = base.header_
    scrollCurrentSelectionForm <- newIORef javaNull
    let this = TempHorizontalItemIndexDx header_ base scrollCurrentSelectionForm
    jregisterLevel header_ this
    jregisterMethod header_ "getDx" (\() -> getDx_impl this)
    pure this

initFields_ :: TempHorizontalItemIndexDx -> IO ()
initFields_ this = do
    pure ()

new_1 :: ScrollCurrentSelectionForm.ScrollCurrentSelectionForm -> IO TempHorizontalItemIndexDx
new_1 scrollCurrentSelectionForm = do
    this <- newRecord_
    init_1 this scrollCurrentSelectionForm
    pure this

init_1 :: TempHorizontalItemIndexDx -> ScrollCurrentSelectionForm.ScrollCurrentSelectionForm -> IO ()
init_1 this scrollCurrentSelectionForm = do
        ItemIndexDx.init_ this.base
        initFields_ this
        jset (this).scrollCurrentSelectionForm (scrollCurrentSelectionForm)
        pure ()


-- throws Exception
getDx :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getDx object_ a1 a2 a3 a4 = jmethod object_ "getDx" (\() -> (getDx_impl (javaCast object_ :: TempHorizontalItemIndexDx))) () a1 a2 a3 a4

getDx_super :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getDx_super object_ a1 a2 a3 a4 = (getDx_impl (javaCast object_ :: TempHorizontalItemIndexDx)) a1 a2 a3 a4

getDx_impl :: TempHorizontalItemIndexDx -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getDx_impl this index item dx dy = do
        (ScrollCurrentSelectionForm.getXTempHorizontalForm ((jget (this).scrollCurrentSelectionForm)) index item dx dy)


