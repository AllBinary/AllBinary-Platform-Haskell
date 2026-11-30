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
-- package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim
module AuthorizeNetSimData where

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

data AuthorizeNetSimData = AuthorizeNetSimData
    { header_ :: JavaHeader
    }

instance JavaNull AuthorizeNetSimData where
    javaNull = javaNullRecord "AuthorizeNetSimData"

instance JavaEquals AuthorizeNetSimData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AuthorizeNetSimData where
    (==) = jrecordEquals

instance JavaObjectClass AuthorizeNetSimData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim.AuthorizeNetSimData"

x_FP_HASH :: String
x_FP_HASH = "x_fp_hash"

x_FP_SEQUENCE :: String
x_FP_SEQUENCE = "x_fp_sequence"

x_FP_TIMESTAMP :: String
x_FP_TIMESTAMP = "x_fp_timestamp"

x_SHOW_FORM :: String
x_SHOW_FORM = "x_show_form"

x_HEADER_HTML_PAYMENT_FORM :: String
x_HEADER_HTML_PAYMENT_FORM = "x_header_html_payment_form"

x_FOOTER_HTML_PAYMENT_FORM :: String
x_FOOTER_HTML_PAYMENT_FORM = "x_footer_html_payment_form"

x_HEADER_HTML_RECEIPT :: String
x_HEADER_HTML_RECEIPT = "x_header_html_receipt"

x_FOOTER_HTML_RECEIPT :: String
x_FOOTER_HTML_RECEIPT = "x_footer_html_receipt"

x_RECEIPT_LINK_TEXT :: String
x_RECEIPT_LINK_TEXT = "x_receipt_link_text"

x_RECEIPT_LINK_URL :: String
x_RECEIPT_LINK_URL = "x_receipt_link_url"

x_LOGO_URL :: String
x_LOGO_URL = "x_logo_url"

x_BACKGROUND_URL :: String
x_BACKGROUND_URL = "x_background_url"

x_COLOR_BACKGROUND :: String
x_COLOR_BACKGROUND = "x_color_background"

x_COLOR_LINK :: String
x_COLOR_LINK = "x_color_link"

x_COLOR_TEXT :: String
x_COLOR_TEXT = "x_color_text"

x_RELAY_URL :: String
x_RELAY_URL = "x_relay_url"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AuthorizeNetSimData
newRecord_ = do
    header_ <- newJavaHeader
    let this = AuthorizeNetSimData header_
    jregisterLevel header_ this
    pure this

initFields_ :: AuthorizeNetSimData -> IO ()
initFields_ this = do
    pure ()

new_ :: IO AuthorizeNetSimData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AuthorizeNetSimData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


