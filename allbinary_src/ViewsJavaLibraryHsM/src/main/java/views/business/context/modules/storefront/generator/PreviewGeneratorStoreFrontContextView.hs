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
-- package views.business.context.modules.storefront.generator
module PreviewGeneratorStoreFrontContextView (module PreviewGeneratorStoreFrontContextView, module GeneratorStoreFrontContextView) where

import GeneratorStoreFrontContextView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, view, view_super, view_impl, logUtil)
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
import qualified CommonStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified HashMap -- same package or java.lang
import qualified HttpStoreComponentView -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified TransformInfoData -- org.allbinary.logic.visual.transform.info.TransformInfoData
import qualified TransformInfoHttpInterface -- org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified TransformInfosData -- org.allbinary.logic.visual.transform.info.TransformInfosData
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified GeneratorStoreFrontContextView

default (Int, Int64, Double)

data PreviewGeneratorStoreFrontContextView = PreviewGeneratorStoreFrontContextView
    { header_ :: JavaHeader
    , base :: GeneratorStoreFrontContextView.GeneratorStoreFrontContextView
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull PreviewGeneratorStoreFrontContextView where
    javaNull = javaNullRecord "PreviewGeneratorStoreFrontContextView"

instance JavaEquals PreviewGeneratorStoreFrontContextView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PreviewGeneratorStoreFrontContextView where
    (==) = jrecordEquals

instance JavaObjectClass PreviewGeneratorStoreFrontContextView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.business.context.modules.storefront.generator.PreviewGeneratorStoreFrontContextView"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GeneratorStoreFrontContextView.GeneratorStoreFrontContextView) a => JavaFieldOf.JFieldOf n PreviewGeneratorStoreFrontContextView a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" PreviewGeneratorStoreFrontContextView a where
    jfieldOf object = object.logUtil

newRecord_ :: IO PreviewGeneratorStoreFrontContextView
newRecord_ = do
    base <- GeneratorStoreFrontContextView.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = PreviewGeneratorStoreFrontContextView header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "view_0" (\() -> view_impl this)
    pure this

initFields_ :: PreviewGeneratorStoreFrontContextView -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO PreviewGeneratorStoreFrontContextView
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: PreviewGeneratorStoreFrontContextView -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        GeneratorStoreFrontContextView.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
view :: (JavaObjectClass this_) => this_ -> IO (String)
view object_ = jmethod object_ "view_0" (\() -> (view_impl (javaCast object_ :: PreviewGeneratorStoreFrontContextView))) ()

view_super :: (JavaObjectClass this_) => this_ -> IO (String)
view_super object_ = (view_impl (javaCast object_ :: PreviewGeneratorStoreFrontContextView))

view_impl :: PreviewGeneratorStoreFrontContextView -> IO (String)
view_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.base.commonStrings)).eXCEPTION) this "view()" e)
            javaThrow (e)
            ) $ do
            httpTransformInfoInterface <- jpure ((javaCast (jio (GeneratorStoreFrontContextView.getTransformInfoInterface this)) :: TransformInfoHttpInterface.TransformInfoHttpInterface))
            Control.Monad.void (HashMap.put ((jio (TransformInfoHttpInterface.getPropertiesHashMap httpTransformInfoInterface))) (jget ((jio (TransformInfoData.getInstance))).pARTIAL) ((jget ((jio (CommonSeps.getInstance))).sPACE) ++ (jget ((jio (TransformInfosData.getInstance))).pREVIEW)))
            javaReturn =<< (GeneratorStoreFrontContextView.view_j1 this (jget ((jio (TransformInfosData.getInstance))).pREVIEW))


