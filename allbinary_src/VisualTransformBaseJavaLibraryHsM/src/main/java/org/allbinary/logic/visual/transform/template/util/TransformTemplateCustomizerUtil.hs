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
-- package org.allbinary.logic.visual.transform.template.util
module TransformTemplateCustomizerUtil where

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
import qualified BasicArrayList -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified GLOBALS2 -- org.allbinary.globals.GLOBALS2
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified Replace -- org.allbinary.logic.string.regex.replace.Replace
import qualified CustomizerTransformInfoData -- org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData
import qualified BodyData -- org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData
import qualified TitleData -- org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data TransformTemplateCustomizerUtil = TransformTemplateCustomizerUtil
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , cUSTOMIZER_NAME :: IORef (String)
    , bODY_VIEWNAMEKEY :: IORef (String)
    , tITLE_VIEWNAMEKEY :: IORef (String)
    , gLOBALS_NEW :: IORef (String)
    , gLOBALS_INSERT :: IORef (String)
    , gLOBALS_DELETE :: IORef (String)
    , gLOBALS_EDIT :: IORef (String)
    , gLOBALS_UPDATE :: IORef (String)
    }

instance JavaNull TransformTemplateCustomizerUtil where
    javaNull = javaNullRecord "TransformTemplateCustomizerUtil"

instance JavaEquals TransformTemplateCustomizerUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformTemplateCustomizerUtil where
    (==) = jrecordEquals

instance JavaObjectClass TransformTemplateCustomizerUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TransformTemplateCustomizerUtil a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOMIZER_NAME" TransformTemplateCustomizerUtil a where
    jfieldOf object = object.cUSTOMIZER_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bODY_VIEWNAMEKEY" TransformTemplateCustomizerUtil a where
    jfieldOf object = object.bODY_VIEWNAMEKEY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tITLE_VIEWNAMEKEY" TransformTemplateCustomizerUtil a where
    jfieldOf object = object.tITLE_VIEWNAMEKEY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gLOBALS_NEW" TransformTemplateCustomizerUtil a where
    jfieldOf object = object.gLOBALS_NEW

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gLOBALS_INSERT" TransformTemplateCustomizerUtil a where
    jfieldOf object = object.gLOBALS_INSERT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gLOBALS_DELETE" TransformTemplateCustomizerUtil a where
    jfieldOf object = object.gLOBALS_DELETE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gLOBALS_EDIT" TransformTemplateCustomizerUtil a where
    jfieldOf object = object.gLOBALS_EDIT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gLOBALS_UPDATE" TransformTemplateCustomizerUtil a where
    jfieldOf object = object.gLOBALS_UPDATE

instance_ :: TransformTemplateCustomizerUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TransformTemplateCustomizerUtil
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    cUSTOMIZER_NAME <- newIORef ""
    bODY_VIEWNAMEKEY <- newIORef ""
    tITLE_VIEWNAMEKEY <- newIORef ""
    gLOBALS_NEW <- newIORef ""
    gLOBALS_INSERT <- newIORef ""
    gLOBALS_DELETE <- newIORef ""
    gLOBALS_EDIT <- newIORef ""
    gLOBALS_UPDATE <- newIORef ""
    let this = TransformTemplateCustomizerUtil header_ logUtil cUSTOMIZER_NAME bODY_VIEWNAMEKEY tITLE_VIEWNAMEKEY gLOBALS_NEW gLOBALS_INSERT gLOBALS_DELETE gLOBALS_EDIT gLOBALS_UPDATE
    jregisterLevel header_ this
    jregisterMethod header_ "getPageNameHack" (\() -> getPageNameHack_impl this)
    pure this

initFields_ :: TransformTemplateCustomizerUtil -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance :: IO (TransformTemplateCustomizerUtil)
getInstance = do
        jpure (TransformTemplateCustomizerUtil.instance_)

new_ :: IO TransformTemplateCustomizerUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TransformTemplateCustomizerUtil -> IO ()
init_ this = do
        initFields_ this
        commonStrings <- (CommonStrings.getInstance)
        sPACE <- jpure ((jget ((jio (CommonSeps.getInstance))).sPACE))
        jset (this).cUSTOMIZER_NAME ((sPACE ++ CustomizerTransformInfoData.nAME))
        jset (this).bODY_VIEWNAMEKEY ((sPACE ++ (jget ((jio (BodyData.getInstance))).vIEWNAMEKEY)))
        jset (this).tITLE_VIEWNAMEKEY ((sPACE ++ (jget ((jio (TitleData.getInstance))).vIEWNAMEKEY)))
        jset (this).gLOBALS_NEW ((GLOBALS2.nEW ++ sPACE))
        jset (this).gLOBALS_INSERT (((jget (commonStrings).iNSERT) ++ sPACE))
        jset (this).gLOBALS_DELETE (((jget (commonStrings).dELETE) ++ sPACE))
        jset (this).gLOBALS_EDIT ((GLOBALS2.eDIT ++ sPACE))
        jset (this).gLOBALS_UPDATE (((jget (commonStrings).uPDATE) ++ sPACE))
        pure ()


getPageNameHack :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
getPageNameHack object_ a1 a2 = jmethod object_ "getPageNameHack" (\() -> (getPageNameHack_impl (javaCast object_ :: TransformTemplateCustomizerUtil))) () a1 a2

getPageNameHack_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
getPageNameHack_super object_ a1 a2 = (getPageNameHack_impl (javaCast object_ :: TransformTemplateCustomizerUtil)) a1 a2

getPageNameHack_impl :: TransformTemplateCustomizerUtil -> String -> String -> IO (String)
getPageNameHack_impl this viewName storeName = do
        sPACE <- jpure ((jget ((jio (CommonSeps.getInstance))).sPACE))
        oNE_EMPTY_STRING_ARRAY <- jpure ((jget ((jio (StringUtil.getInstance))).oNE_EMPTY_STRING_ARRAY))
        hashMap <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(viewName ++ sPACE)]) oNE_EMPTY_STRING_ARRAY)
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(storeName ++ sPACE)]) oNE_EMPTY_STRING_ARRAY)
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(jget (this).cUSTOMIZER_NAME)]) oNE_EMPTY_STRING_ARRAY)
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(jget (this).bODY_VIEWNAMEKEY)]) oNE_EMPTY_STRING_ARRAY)
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(jget (this).tITLE_VIEWNAMEKEY)]) oNE_EMPTY_STRING_ARRAY)
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(jget (this).gLOBALS_NEW)]) oNE_EMPTY_STRING_ARRAY)
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(jget (this).gLOBALS_INSERT)]) oNE_EMPTY_STRING_ARRAY)
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(jget (this).gLOBALS_DELETE)]) oNE_EMPTY_STRING_ARRAY)
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(jget (this).gLOBALS_EDIT)]) oNE_EMPTY_STRING_ARRAY)
        Control.Monad.void (HashMap.put hashMap (jarrayFromList [(jget (this).gLOBALS_UPDATE)]) oNE_EMPTY_STRING_ARRAY)
        replace <- jpure (javaNull)
        rootViewName <- (Replace.all replace viewName)
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("RootViewName for ObjectConfig: " ++ rootViewName) this "getPageNameHack")
        jpure (rootViewName)


