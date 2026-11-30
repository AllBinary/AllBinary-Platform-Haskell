{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2006 AllBinary 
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
-- package org.allbinary.game.layer.geological.resources
module GeologicalGeographicMapCellPosition (module GeologicalGeographicMapCellPosition, module GeographicMapCellPosition) where

import GeographicMapCellPosition hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getGeologicalResource, getGeologicalResource_super, getGeologicalResource_impl, geologicalResource)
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
import qualified GeologicalResource -- same package or java.lang
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition

default (Int, Int64, Double)

data GeologicalGeographicMapCellPosition = GeologicalGeographicMapCellPosition
    { header_ :: JavaHeader
    , base :: GeographicMapCellPosition.GeographicMapCellPosition
    , geologicalResource :: IORef (GeologicalResource.GeologicalResource)
    }

instance JavaNull GeologicalGeographicMapCellPosition where
    javaNull = javaNullRecord "GeologicalGeographicMapCellPosition"

instance JavaEquals GeologicalGeographicMapCellPosition where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GeologicalGeographicMapCellPosition where
    (==) = jrecordEquals

instance JavaObjectClass GeologicalGeographicMapCellPosition where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GeographicMapCellPosition.GeographicMapCellPosition) a => JavaFieldOf.JFieldOf n GeologicalGeographicMapCellPosition a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GeologicalResource.GeologicalResource)) => JavaFieldOf.JFieldOf "geologicalResource" GeologicalGeographicMapCellPosition a where
    jfieldOf object = object.geologicalResource

newRecord_ :: IO GeologicalGeographicMapCellPosition
newRecord_ = do
    base <- GeographicMapCellPosition.newRecord_
    let header_ = base.header_
    geologicalResource <- newIORef javaNull
    let this = GeologicalGeographicMapCellPosition header_ base geologicalResource
    jregisterLevel header_ this
    jregisterMethod header_ "getGeologicalResource" (\() -> getGeologicalResource_impl this)
    pure this

initFields_ :: GeologicalGeographicMapCellPosition -> IO ()
initFields_ this = do
    pure ()

new_7 :: Int -> Int -> Int -> Int -> Int -> Int -> GeologicalResource.GeologicalResource -> IO GeologicalGeographicMapCellPosition
new_7 column row columns rows width height geologicalResource = do
    this <- newRecord_
    init_7 this column row columns rows width height geologicalResource
    pure this

init_7 :: GeologicalGeographicMapCellPosition -> Int -> Int -> Int -> Int -> Int -> Int -> GeologicalResource.GeologicalResource -> IO ()
init_7 this column row columns rows width height geologicalResource = do
        GeographicMapCellPosition.init_6 this.base (column) (row) (columns) (rows) (width) (height)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).geologicalResource (geologicalResource)
        pure ()


getGeologicalResource :: (JavaObjectClass this_) => this_ -> IO (GeologicalResource.GeologicalResource)
getGeologicalResource object_ = jmethod object_ "getGeologicalResource" (\() -> (getGeologicalResource_impl (javaCast object_ :: GeologicalGeographicMapCellPosition))) ()

getGeologicalResource_super :: (JavaObjectClass this_) => this_ -> IO (GeologicalResource.GeologicalResource)
getGeologicalResource_super object_ = (getGeologicalResource_impl (javaCast object_ :: GeologicalGeographicMapCellPosition))

getGeologicalResource_impl :: GeologicalGeographicMapCellPosition -> IO (GeologicalResource.GeologicalResource)
getGeologicalResource_impl this = do
        jpure ((jget (this).geologicalResource))


