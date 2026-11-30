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
module InventoryViewFactory where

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
import qualified InventoryViewSearchInterface -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified AbContext -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified SearchRequest -- org.allbinary.logic.control.search.SearchRequest
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified InventorySearch -- views.generic.inventory.InventorySearch
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data InventoryViewFactory = InventoryViewFactory
    { header_ :: JavaHeader
    }

instance JavaNull InventoryViewFactory where
    javaNull = javaNullRecord "InventoryViewFactory"

instance JavaEquals InventoryViewFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq InventoryViewFactory where
    (==) = jrecordEquals

instance JavaObjectClass InventoryViewFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.admin.inventory.listings.InventoryViewFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO InventoryViewFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = InventoryViewFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: InventoryViewFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO InventoryViewFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: InventoryViewFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws LicensingException
getInstance :: SearchRequest.SearchRequest -> IO (InventoryViewSearchInterface.InventoryViewSearchInterface)
getInstance searchRequest = do
    javaCatchReturn $ do
        logUtil <- (LogUtil.getInstance)
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERFACTORYERROR))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) "InventoryViewFactory" "getInstance(SearchRequest)" e)
            javaReturn ((javaNull :: InventoryViewSearchInterface.InventoryViewSearchInterface))
            ) $ do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: InventoryViewSearchInterface.InventoryViewSearchInterface) (InventorySearch.new_1 searchRequest))


