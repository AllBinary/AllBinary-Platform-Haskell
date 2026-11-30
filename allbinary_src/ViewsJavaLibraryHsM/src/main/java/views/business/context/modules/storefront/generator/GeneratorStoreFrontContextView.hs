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
module GeneratorStoreFrontContextView (module GeneratorStoreFrontContextView, module HttpStoreComponentView) where

import HttpStoreComponentView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, view_j1, view_j1_super, view_j1_impl, view, view_j0, view_j0_super, view_j0_impl, view, logUtil)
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
import qualified AbeClientInformationInterface -- same package or java.lang
import qualified HttpComponentView -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified TransformsGeneratorUtil -- org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified TransformInfosData -- org.allbinary.logic.visual.transform.info.TransformInfosData
import qualified HttpStoreComponentView -- views.business.context.modules.storefront.HttpStoreComponentView
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data GeneratorStoreFrontContextView = GeneratorStoreFrontContextView
    { header_ :: JavaHeader
    , base :: HttpStoreComponentView.HttpStoreComponentView
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull GeneratorStoreFrontContextView where
    javaNull = javaNullRecord "GeneratorStoreFrontContextView"

instance JavaEquals GeneratorStoreFrontContextView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GeneratorStoreFrontContextView where
    (==) = jrecordEquals

instance JavaObjectClass GeneratorStoreFrontContextView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.business.context.modules.storefront.generator.GeneratorStoreFrontContextView"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HttpStoreComponentView.HttpStoreComponentView) a => JavaFieldOf.JFieldOf n GeneratorStoreFrontContextView a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GeneratorStoreFrontContextView a where
    jfieldOf object = object.logUtil

newRecord_ :: IO GeneratorStoreFrontContextView
newRecord_ = do
    base <- HttpStoreComponentView.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = GeneratorStoreFrontContextView header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "view_1" (\() -> view_j1_impl this)
    jregisterMethod header_ "view_0" (\() -> view_j0_impl this)
    pure this

initFields_ :: GeneratorStoreFrontContextView -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO GeneratorStoreFrontContextView
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: GeneratorStoreFrontContextView -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        HttpStoreComponentView.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("View Name: " ++ (jio (TransformInfoInterface.getName transformInfoInterface))) this (jget ((jget (this).base.commonStrings)).cONSTRUCTOR))
        pure ()


-- throws Exception
view_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
view_j1 object_ a1 = jmethod object_ "view_1" (\() -> (view_j1_impl (javaCast object_ :: GeneratorStoreFrontContextView))) () a1

view_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
view_j1_super object_ a1 = (view_j1_impl (javaCast object_ :: GeneratorStoreFrontContextView)) a1

view_j1_impl :: GeneratorStoreFrontContextView -> String -> IO (String)
view_j1_impl this group = do
    javaCatchReturn $ do
        result <- (TransformsGeneratorUtil.generateComponentsFromObjectConfig_j3 ((jio (TransformsGeneratorUtil.getInstance))) (jget (this).base.base.abeClientInformation) (jio (HttpStoreComponentView.getTransformInfoInterface this)) group)
        if (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).jSPEXTRAOUTPUT))) then do
            javaReturn (result)
        else do
            javaReturn ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))


-- throws Exception
view_j0 :: (JavaObjectClass this_) => this_ -> IO (String)
view_j0 object_ = jmethod object_ "view_0" (\() -> (view_j0_impl (javaCast object_ :: GeneratorStoreFrontContextView))) ()

view_j0_super :: (JavaObjectClass this_) => this_ -> IO (String)
view_j0_super object_ = (view_j0_impl (javaCast object_ :: GeneratorStoreFrontContextView))

view_j0_impl :: GeneratorStoreFrontContextView -> IO (String)
view_j0_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).eXCEPTION) this "view()" e)
            javaThrow (e)
            ) $ do
            javaReturn =<< (GeneratorStoreFrontContextView.view_j1 this (jget ((jio (TransformInfosData.getInstance))).aLL))

-- The Java overloads of view by their parameter count
class JArity_GeneratorStoreFrontContextView_view f_ where
    view :: f_
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (String)) => JArity_GeneratorStoreFrontContextView_view (this_ -> a1 -> IO r_) where
    view = view_j1
instance (JavaObjectClass this_, r_ ~ (String)) => JArity_GeneratorStoreFrontContextView_view (this_ -> IO r_) where
    view = view_j0


