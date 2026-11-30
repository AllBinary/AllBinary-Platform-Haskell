{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.configuration
module ApplicationConfiguration where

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
import qualified Feature -- org.allbinary.game.configuration.feature.Feature
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified MainFeatureFactory -- org.allbinary.game.configuration.feature.MainFeatureFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data ApplicationConfiguration = ApplicationConfiguration
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , fullscreen :: IORef (Bool)
    , showTitleBar :: IORef (Bool)
    , progressBarView :: IORef (Bool)
    }

instance JavaNull ApplicationConfiguration where
    javaNull = javaNullRecord "ApplicationConfiguration"

instance JavaEquals ApplicationConfiguration where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ApplicationConfiguration where
    (==) = jrecordEquals

instance JavaObjectClass ApplicationConfiguration where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.configuration.ApplicationConfiguration"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ApplicationConfiguration a where
    jfieldOf object = object.logUtil

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "fullscreen" ApplicationConfiguration a where
    jfieldOf object = object.fullscreen

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "showTitleBar" ApplicationConfiguration a where
    jfieldOf object = object.showTitleBar

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "progressBarView" ApplicationConfiguration a where
    jfieldOf object = object.progressBarView

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO ApplicationConfiguration
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    fullscreen <- newIORef False
    showTitleBar <- newIORef False
    progressBarView <- newIORef False
    let this = ApplicationConfiguration header_ logUtil fullscreen showTitleBar progressBarView
    jregisterLevel header_ this
    jregisterMethod header_ "read" (\() -> read_impl this)
    jregisterMethod header_ "write" (\() -> write_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "setFullscreen" (\() -> setFullscreen_impl this)
    jregisterMethod header_ "isFullscreen" (\() -> isFullscreen_impl this)
    jregisterMethod header_ "setShowTitleBar" (\() -> setShowTitleBar_impl this)
    jregisterMethod header_ "isShowTitleBar" (\() -> isShowTitleBar_impl this)
    jregisterMethod header_ "setProgressBarView" (\() -> setProgressBarView_impl this)
    jregisterMethod header_ "isProgressBarView" (\() -> isProgressBarView_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: ApplicationConfiguration -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.fullscreen (True)
    jset this.showTitleBar (False)
    jset this.progressBarView (False)
    pure ()


getInstance :: IO (ApplicationConfiguration)
getInstance = do
        when ((jget ApplicationConfiguration.instance_) == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (new_))
            jset ApplicationConfiguration.instance_ (assignedValue)
        jpure ((javaCast (jget ApplicationConfiguration.instance_) :: ApplicationConfiguration))

new_ :: IO ApplicationConfiguration
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ApplicationConfiguration -> IO ()
init_ this = do
        initFields_ this
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (ApplicationConfiguration.read this)
        pure ()


-- throws Exception
read :: (JavaObjectClass this_) => this_ -> IO (())
read object_ = jmethod object_ "read" (\() -> (read_impl (javaCast object_ :: ApplicationConfiguration))) ()

read_super :: (JavaObjectClass this_) => this_ -> IO (())
read_super object_ = (read_impl (javaCast object_ :: ApplicationConfiguration))

read_impl :: ApplicationConfiguration -> IO (())
read_impl this = do
        Control.Monad.void (ApplicationConfiguration.setFullscreen this True)
        Control.Monad.void (ApplicationConfiguration.setProgressBarView this False)
        Control.Monad.void (ApplicationConfiguration.setShowTitleBar this False)
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Read Configuration: " ++ (jio (ApplicationConfiguration.toString this))) this "read")
        pure ()


-- throws Exception
write :: (JavaObjectClass this_) => this_ -> IO (())
write object_ = jmethod object_ "write" (\() -> (write_impl (javaCast object_ :: ApplicationConfiguration))) ()

write_super :: (JavaObjectClass this_) => this_ -> IO (())
write_super object_ = (write_impl (javaCast object_ :: ApplicationConfiguration))

write_impl :: ApplicationConfiguration -> IO (())
write_impl this = do
        pure ()


-- throws Exception
update :: (JavaObjectClass this_) => this_ -> Feature.Feature -> IO (())
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: ApplicationConfiguration))) () a1

update_super :: (JavaObjectClass this_) => this_ -> Feature.Feature -> IO (())
update_super object_ a1 = (update_impl (javaCast object_ :: ApplicationConfiguration)) a1

update_impl :: ApplicationConfiguration -> Feature.Feature -> IO (())
update_impl this gameFeature = do
        when (gameFeature == (jget ((jio (MainFeatureFactory.getInstance))).fULL_SCREEN)) $ do
            features <- (Features.getInstance)
            if (jio (Features.isFeature features gameFeature)) then do
                when (Prelude.not (jio (ApplicationConfiguration.isFullscreen this))) $ do
                    Control.Monad.void (ApplicationConfiguration.setFullscreen this True)
                    Control.Monad.void (ApplicationConfiguration.write this)
            else do
                when (jio (ApplicationConfiguration.isFullscreen this)) $ do
                    Control.Monad.void (ApplicationConfiguration.setFullscreen this False)
                    Control.Monad.void (ApplicationConfiguration.write this)
        pure ()


setFullscreen :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFullscreen object_ a1 = jmethod object_ "setFullscreen" (\() -> (setFullscreen_impl (javaCast object_ :: ApplicationConfiguration))) () a1

setFullscreen_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFullscreen_super object_ a1 = (setFullscreen_impl (javaCast object_ :: ApplicationConfiguration)) a1

setFullscreen_impl :: ApplicationConfiguration -> Bool -> IO (())
setFullscreen_impl this fullscreen = do
        jset (this).fullscreen (fullscreen)
        pure ()


isFullscreen :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFullscreen object_ = jmethod object_ "isFullscreen" (\() -> (isFullscreen_impl (javaCast object_ :: ApplicationConfiguration))) ()

isFullscreen_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFullscreen_super object_ = (isFullscreen_impl (javaCast object_ :: ApplicationConfiguration))

isFullscreen_impl :: ApplicationConfiguration -> IO (Bool)
isFullscreen_impl this = do
        jpure ((jget (this).fullscreen))


setShowTitleBar :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setShowTitleBar object_ a1 = jmethod object_ "setShowTitleBar" (\() -> (setShowTitleBar_impl (javaCast object_ :: ApplicationConfiguration))) () a1

setShowTitleBar_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setShowTitleBar_super object_ a1 = (setShowTitleBar_impl (javaCast object_ :: ApplicationConfiguration)) a1

setShowTitleBar_impl :: ApplicationConfiguration -> Bool -> IO (())
setShowTitleBar_impl this showTitleBar = do
        jset (this).showTitleBar (showTitleBar)
        pure ()


isShowTitleBar :: (JavaObjectClass this_) => this_ -> IO (Bool)
isShowTitleBar object_ = jmethod object_ "isShowTitleBar" (\() -> (isShowTitleBar_impl (javaCast object_ :: ApplicationConfiguration))) ()

isShowTitleBar_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isShowTitleBar_super object_ = (isShowTitleBar_impl (javaCast object_ :: ApplicationConfiguration))

isShowTitleBar_impl :: ApplicationConfiguration -> IO (Bool)
isShowTitleBar_impl this = do
        jpure ((jget (this).showTitleBar))


setProgressBarView :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setProgressBarView object_ a1 = jmethod object_ "setProgressBarView" (\() -> (setProgressBarView_impl (javaCast object_ :: ApplicationConfiguration))) () a1

setProgressBarView_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setProgressBarView_super object_ a1 = (setProgressBarView_impl (javaCast object_ :: ApplicationConfiguration)) a1

setProgressBarView_impl :: ApplicationConfiguration -> Bool -> IO (())
setProgressBarView_impl this progressBarView = do
        jset (this).progressBarView (progressBarView)
        pure ()


isProgressBarView :: (JavaObjectClass this_) => this_ -> IO (Bool)
isProgressBarView object_ = jmethod object_ "isProgressBarView" (\() -> (isProgressBarView_impl (javaCast object_ :: ApplicationConfiguration))) ()

isProgressBarView_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isProgressBarView_super object_ = (isProgressBarView_impl (javaCast object_ :: ApplicationConfiguration))

isProgressBarView_impl :: ApplicationConfiguration -> IO (Bool)
isProgressBarView_impl this = do
        jpure ((jget (this).progressBarView))


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: ApplicationConfiguration))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: ApplicationConfiguration))

toString_impl :: ApplicationConfiguration -> IO (String)
toString_impl this = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer "isFullscreen: ")
        Control.Monad.void (StringMaker.appendboolean stringBuffer (jio (ApplicationConfiguration.isFullscreen this)))
        Control.Monad.void (StringMaker.append stringBuffer " isProgressBarView: ")
        Control.Monad.void (StringMaker.appendboolean stringBuffer (jio (ApplicationConfiguration.isProgressBarView this)))
        Control.Monad.void (StringMaker.append stringBuffer " isShowTitleBar: ")
        Control.Monad.void (StringMaker.appendboolean stringBuffer (jio (ApplicationConfiguration.isShowTitleBar this)))
        (StringMaker.toString stringBuffer)


