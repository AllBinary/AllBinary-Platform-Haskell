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
-- package org.allbinary.game.layer.unit
module Unit3DecalGameResources (module Unit3DecalGameResources, module BasicGameResources) where

import BasicGameResources hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, append, append_super, append_impl, getString, getString_super, getString_impl, instance_)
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
import qualified Any -- same package or java.lang
import qualified BasicGameResources -- org.allbinary.game.layer.resources.BasicGameResources
import qualified GameGraphicsResourceUtil -- org.allbinary.game.layer.resources.GameGraphicsResourceUtil
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GraphicsFeatureFactory -- org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data Unit3DecalGameResources = Unit3DecalGameResources
    { header_ :: JavaHeader
    , base :: BasicGameResources.BasicGameResources
    }

instance JavaNull Unit3DecalGameResources where
    javaNull = javaNullRecord "Unit3DecalGameResources"

instance JavaEquals Unit3DecalGameResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Unit3DecalGameResources where
    (==) = jrecordEquals

instance JavaObjectClass Unit3DecalGameResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.unit.Unit3DecalGameResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicGameResources.BasicGameResources) a => JavaFieldOf.JFieldOf n Unit3DecalGameResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO Unit3DecalGameResources
newRecord_ = do
    base <- BasicGameResources.newRecord_
    let header_ = base.header_
    let this = Unit3DecalGameResources header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "append" (\() -> append_impl this)
    jregisterMethod header_ "getString" (\() -> getString_impl this)
    pure this

initFields_ :: Unit3DecalGameResources -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (BasicGameResources.BasicGameResources)
getInstance = do
        when ((jget Unit3DecalGameResources.instance_) == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (new_))
            jset Unit3DecalGameResources.instance_ (assignedValue)
        jpure ((javaCast (javaCast (jget Unit3DecalGameResources.instance_) :: Unit3DecalGameResources) :: BasicGameResources.BasicGameResources))

new_ :: IO Unit3DecalGameResources
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Unit3DecalGameResources -> IO ()
init_ this = do
        BasicGameResources.init_ this.base
        initFields_ this
        rOOT <- jpure ("/unit_decal")
        sMALL <- jpure ("_40_by_40.png")
        mEDIUM <- jpure (sMALL)
        sIZE_FOUR <- jpure (sMALL)
        sIZE_FIVE <- jpure (sMALL)
        sIZE_SIX <- jpure (sMALL)
        sIZE <- jpure ((jarrayFromList [sMALL, mEDIUM, sIZE_FOUR, sIZE_FIVE, sIZE_SIX]))
        Control.Monad.void (BasicGameResources.init_super this.base rOOT sIZE)
        pure ()


-- throws Exception
append :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
append object_ a1 a2 = jmethod object_ "append" (\() -> (append_impl (javaCast object_ :: Unit3DecalGameResources))) () a1 a2

append_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
append_super object_ a1 a2 = (append_impl (javaCast object_ :: Unit3DecalGameResources)) a1 a2

append_impl :: Unit3DecalGameResources -> String -> String -> IO (())
append_impl this rOOT sizeString = do
        Control.Monad.void (BasicGameResources.append_super this.base rOOT sizeString)
        pure ()


-- throws Exception
getString :: (JavaObjectClass this_) => this_ -> IO (String)
getString object_ = jmethod object_ "getString" (\() -> (getString_impl (javaCast object_ :: Unit3DecalGameResources))) ()

getString_super :: (JavaObjectClass this_) => this_ -> IO (String)
getString_super object_ = (getString_impl (javaCast object_ :: Unit3DecalGameResources))

getString_impl :: Unit3DecalGameResources -> IO (String)
getString_impl this = do
    javaCatchReturn $ do
        if (jio (AndroidUtil.isAndroid)) then do
            javaReturn =<< (GameGraphicsResourceUtil.getStringForFeature ((jio (GameGraphicsResourceUtil.getInstance))) (jget ((jio (GraphicsFeatureFactory.getInstance))).sPRITE_QUARTER_ROTATION_GRAPHICS))
        else do
            javaReturn =<< (BasicGameResources.getString_super this.base)


