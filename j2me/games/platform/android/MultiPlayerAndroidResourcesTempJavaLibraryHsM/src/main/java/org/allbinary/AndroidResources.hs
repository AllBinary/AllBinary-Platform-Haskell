{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary
module AndroidResources where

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
import qualified Jdrawable -- same package or java.lang
import qualified Jid -- same package or java.lang
import qualified Jlayout -- same package or java.lang
import qualified Jraw -- same package or java.lang
import qualified Jstring -- same package or java.lang
import qualified R -- org.allbinary.game.testgamedemo.R

default (Int, Int64, Double)

data AndroidResources = AndroidResources
    { header_ :: JavaHeader
    , jdrawable :: IORef (Jdrawable.Jdrawable)
    , jid :: IORef (Jid.Jid)
    , jlayout :: IORef (Jlayout.Jlayout)
    , jraw :: IORef (Jraw.Jraw)
    , jstring :: IORef (Jstring.Jstring)
    }

instance JavaNull AndroidResources where
    javaNull = javaNullRecord "AndroidResources"

instance JavaEquals AndroidResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AndroidResources where
    (==) = jrecordEquals

instance JavaObjectClass AndroidResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.AndroidResources"

instance (a ~ (Jdrawable.Jdrawable)) => JavaFieldOf.JFieldOf "jdrawable" AndroidResources a where
    jfieldOf object = object.jdrawable

instance (a ~ (Jid.Jid)) => JavaFieldOf.JFieldOf "jid" AndroidResources a where
    jfieldOf object = object.jid

instance (a ~ (Jlayout.Jlayout)) => JavaFieldOf.JFieldOf "jlayout" AndroidResources a where
    jfieldOf object = object.jlayout

instance (a ~ (Jraw.Jraw)) => JavaFieldOf.JFieldOf "jraw" AndroidResources a where
    jfieldOf object = object.jraw

instance (a ~ (Jstring.Jstring)) => JavaFieldOf.JFieldOf "jstring" AndroidResources a where
    jfieldOf object = object.jstring

instance_ :: AndroidResources
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AndroidResources
newRecord_ = do
    header_ <- newJavaHeader
    jdrawable <- newIORef javaNull
    jid <- newIORef javaNull
    jlayout <- newIORef javaNull
    jraw <- newIORef javaNull
    jstring <- newIORef javaNull
    let this = AndroidResources header_ jdrawable jid jlayout jraw jstring
    jregisterLevel header_ this
    pure this

initFields_ :: AndroidResources -> IO ()
initFields_ this = do
    jset this.jdrawable =<< (Jdrawable.new_)
    jset this.jid =<< (Jid.new_)
    jset this.jlayout =<< (Jlayout.new_)
    jset this.jraw =<< (Jraw.new_)
    jset this.jstring =<< (Jstring.new_)
    pure ()

new_ :: IO AndroidResources
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AndroidResources -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (AndroidResources)
getInstance = do
        jpure (AndroidResources.instance_)


