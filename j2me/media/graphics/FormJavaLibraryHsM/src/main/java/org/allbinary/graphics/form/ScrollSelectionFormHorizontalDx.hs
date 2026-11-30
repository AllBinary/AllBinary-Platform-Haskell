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
module ScrollSelectionFormHorizontalDx (module ScrollSelectionFormHorizontalDx, module ItemIndexDx) where

import ItemIndexDx hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getDx, getDx_super, getDx_impl, scrollSelectionForm)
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
import qualified ScrollSelectionForm -- same package or java.lang
import qualified ABCustomItem -- org.allbinary.graphics.form.item.ABCustomItem
import qualified ItemIndexDx

default (Int, Int64, Double)

data ScrollSelectionFormHorizontalDx = ScrollSelectionFormHorizontalDx
    { header_ :: JavaHeader
    , base :: ItemIndexDx.ItemIndexDx
    , scrollSelectionForm :: IORef (ScrollSelectionForm.ScrollSelectionForm)
    }

instance JavaNull ScrollSelectionFormHorizontalDx where
    javaNull = javaNullRecord "ScrollSelectionFormHorizontalDx"

instance JavaEquals ScrollSelectionFormHorizontalDx where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ScrollSelectionFormHorizontalDx where
    (==) = jrecordEquals

instance JavaObjectClass ScrollSelectionFormHorizontalDx where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.form.ScrollSelectionFormHorizontalDx"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ItemIndexDx.ItemIndexDx) a => JavaFieldOf.JFieldOf n ScrollSelectionFormHorizontalDx a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (ScrollSelectionForm.ScrollSelectionForm)) => JavaFieldOf.JFieldOf "scrollSelectionForm" ScrollSelectionFormHorizontalDx a where
    jfieldOf object = object.scrollSelectionForm

newRecord_ :: IO ScrollSelectionFormHorizontalDx
newRecord_ = do
    base <- ItemIndexDx.newRecord_
    let header_ = base.header_
    scrollSelectionForm <- newIORef javaNull
    let this = ScrollSelectionFormHorizontalDx header_ base scrollSelectionForm
    jregisterLevel header_ this
    jregisterMethod header_ "getDx" (\() -> getDx_impl this)
    pure this

initFields_ :: ScrollSelectionFormHorizontalDx -> IO ()
initFields_ this = do
    pure ()

new_1 :: ScrollSelectionForm.ScrollSelectionForm -> IO ScrollSelectionFormHorizontalDx
new_1 scrollSelectionForm = do
    this <- newRecord_
    init_1 this scrollSelectionForm
    pure this

init_1 :: ScrollSelectionFormHorizontalDx -> ScrollSelectionForm.ScrollSelectionForm -> IO ()
init_1 this scrollSelectionForm = do
        ItemIndexDx.init_ this.base
        initFields_ this
        jset (this).scrollSelectionForm (scrollSelectionForm)
        pure ()


-- throws Exception
getDx :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getDx object_ a1 a2 a3 a4 = jmethod object_ "getDx" (\() -> (getDx_impl (javaCast object_ :: ScrollSelectionFormHorizontalDx))) () a1 a2 a3 a4

getDx_super :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getDx_super object_ a1 a2 a3 a4 = (getDx_impl (javaCast object_ :: ScrollSelectionFormHorizontalDx)) a1 a2 a3 a4

getDx_impl :: ScrollSelectionFormHorizontalDx -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getDx_impl this index item dx dy = do
        (ScrollSelectionForm.getSelectedIndexForPointHorizontalDx ((jget (this).scrollSelectionForm)) index item dx dy)


