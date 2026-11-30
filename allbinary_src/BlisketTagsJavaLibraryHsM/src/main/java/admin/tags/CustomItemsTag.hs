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
-- package admin.tags
module CustomItemsTag (module CustomItemsTag, module TableTag) where

import TableTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15)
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
import qualified CustomItemsHelperFactory -- admin.taghelpers.CustomItemsHelperFactory
import qualified CustomItemsRequestHelperFactory -- admin.taghelpers.CustomItemsRequestHelperFactory
import qualified TableTag

default (Int, Int64, Double)

data CustomItemsTag = CustomItemsTag
    { header_ :: JavaHeader
    , base :: TableTag.TableTag
    }

instance JavaNull CustomItemsTag where
    javaNull = javaNullRecord "CustomItemsTag"

instance JavaEquals CustomItemsTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CustomItemsTag where
    (==) = jrecordEquals

instance JavaObjectClass CustomItemsTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.tags.CustomItemsTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TableTag.TableTag) a => JavaFieldOf.JFieldOf n CustomItemsTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO CustomItemsTag
newRecord_ = do
    base <- TableTag.newRecord_
    let header_ = base.header_
    let this = CustomItemsTag header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: CustomItemsTag -> IO ()
initFields_ this = do
    pure ()

new_ :: IO CustomItemsTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CustomItemsTag -> IO ()
init_ this = do
        TableTag.init_ this.base
        initFields_ this
        Control.Monad.void (TableTag.setTagHelperFactory this (javaCast (jio (CustomItemsHelperFactory.new_))))
        Control.Monad.void (TableTag.setTagRequestHelperFactory this (javaCast (jio (CustomItemsRequestHelperFactory.new_))))
        pure ()


