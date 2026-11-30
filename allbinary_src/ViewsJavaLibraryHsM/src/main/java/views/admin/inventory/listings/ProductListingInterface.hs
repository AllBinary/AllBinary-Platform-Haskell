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
-- package views.admin.inventory.listings
module ProductListingInterface where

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

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data ProductListingInterface = ProductListingInterface
    { header_ :: JavaHeader
    }

instance JavaNull ProductListingInterface where
    javaNull = javaNullRecord "ProductListingInterface"

instance JavaEquals ProductListingInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ProductListingInterface where
    (==) = jrecordEquals

instance JavaObjectClass ProductListingInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.admin.inventory.listings.ProductListingInterface"

fromHeader_ :: JavaHeader -> ProductListingInterface
fromHeader_ header = ProductListingInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (ProductListingInterface header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


-- throws Exception
generateAll_j0 :: (JavaObjectClass this_) => this_ -> IO (String)
generateAll_j0 object_ = jmethod object_ "generateAll" (\() -> (generateAll_j0_impl (javaCast object_ :: ProductListingInterface))) ()

generateAll_j0_super :: (JavaObjectClass this_) => this_ -> IO (String)
generateAll_j0_super object_ = (generateAll_j0_impl (javaCast object_ :: ProductListingInterface))

generateAll_j0_impl :: ProductListingInterface -> IO (String)
generateAll_j0_impl this = javaAbstractMethod "generateAll"


-- throws Exception
generateAll_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
generateAll_j1 object_ a1 = jmethod object_ "generateAll_1" (\() -> (generateAll_j1_impl (javaCast object_ :: ProductListingInterface))) () a1

generateAll_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
generateAll_j1_super object_ a1 = (generateAll_j1_impl (javaCast object_ :: ProductListingInterface)) a1

generateAll_j1_impl :: ProductListingInterface -> String -> IO (String)
generateAll_j1_impl this storeName = javaAbstractMethod "generateAll"

-- The Java overloads of generateAll by their parameter count
class JArity_ProductListingInterface_generateAll f_ where
    generateAll :: f_
instance (JavaObjectClass this_, r_ ~ (String)) => JArity_ProductListingInterface_generateAll (this_ -> IO r_) where
    generateAll = generateAll_j0
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (String)) => JArity_ProductListingInterface_generateAll (this_ -> a1 -> IO r_) where
    generateAll = generateAll_j1


