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
-- package org.allbinary.logic.visual.dhtml.html.input
module HtmlInput (module HtmlInput, module HtmlTag) where

import HtmlTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, toString, toString_super, toString_impl, eND, sTARTINPUT, eNDINPUT, tYPE, nAME, before, type_, name, after)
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
import qualified HashMap -- same package or java.lang
import qualified Set -- same package or java.lang
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified HtmlTag -- org.allbinary.logic.visual.dhtml.html.HtmlTag

default (Int, Int64, Double)

data HtmlInput = HtmlInput
    { header_ :: JavaHeader
    , base :: HtmlTag.HtmlTag
    , eND :: IORef (String)
    , sTARTINPUT :: IORef (String)
    , eNDINPUT :: IORef (String)
    , tYPE :: IORef (String)
    , nAME :: IORef (String)
    , before :: IORef (String)
    , type_ :: IORef (String)
    , name :: IORef (String)
    , after :: IORef (String)
    }

instance JavaNull HtmlInput where
    javaNull = javaNullRecord "HtmlInput"

instance JavaEquals HtmlInput where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HtmlInput where
    (==) = jrecordEquals

instance JavaObjectClass HtmlInput where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.dhtml.html.input.HtmlInput"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HtmlTag.HtmlTag) a => JavaFieldOf.JFieldOf n HtmlInput a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eND" HtmlInput a where
    jfieldOf object = object.eND

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTARTINPUT" HtmlInput a where
    jfieldOf object = object.sTARTINPUT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eNDINPUT" HtmlInput a where
    jfieldOf object = object.eNDINPUT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tYPE" HtmlInput a where
    jfieldOf object = object.tYPE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAME" HtmlInput a where
    jfieldOf object = object.nAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "before" HtmlInput a where
    jfieldOf object = object.before

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" HtmlInput a where
    jfieldOf object = object.type_

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" HtmlInput a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "after" HtmlInput a where
    jfieldOf object = object.after

newRecord_ :: IO HtmlInput
newRecord_ = do
    base <- HtmlTag.newRecord_
    let header_ = base.header_
    eND <- newIORef ""
    sTARTINPUT <- newIORef ""
    eNDINPUT <- newIORef ""
    tYPE <- newIORef ""
    nAME <- newIORef ""
    before <- newIORef ""
    type_ <- newIORef ""
    name <- newIORef ""
    after <- newIORef ""
    let this = HtmlInput header_ base eND sTARTINPUT eNDINPUT tYPE nAME before type_ name after
    jregisterLevel header_ this
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: HtmlInput -> IO ()
initFields_ this = do
    jset this.eND (">")
    jset this.sTARTINPUT ("<INPUT ")
    jset this.eNDINPUT ("</INPUT>")
    jset this.tYPE ("TYPE=\"")
    jset this.nAME ("NAME=\"")
    pure ()

new_4 :: String -> String -> String -> String -> IO HtmlInput
new_4 before type_ name after = do
    this <- newRecord_
    init_4 this before type_ name after
    pure this

init_4 :: HtmlInput -> String -> String -> String -> String -> IO ()
init_4 this before type_ name after = do
        HtmlTag.init_ this.base
        initFields_ this
        jset (this).before (before)
        jset (this).type_ (type_)
        jset (this).name (name)
        jset (this).after (after)
        pure ()


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: HtmlInput))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: HtmlInput))

toString_impl :: HtmlInput -> IO (String)
toString_impl this = do
        stringUtil <- (StringUtil.getInstance)
        result <- newIORef =<< jpure ((jget (stringUtil).eMPTY_STRING))
        attributeKeys <- (Set.toArray ((jio (HashMap.keySet ((jget (this).base.otherAttributes))))))
        attributeSize <- jpure ((jlength attributeKeys))
        jset result ((jget (this).before))
        jset result (((jget result) ++ javaToString (jget (this).sTARTINPUT)))
        jset result (((jget result) ++ javaToString (jget (this).tYPE)))
        jset result (((jget result) ++ javaToString (jget (this).type_)))
        jset result (((jget result) ++ javaToString "\" "))
        jset result (((jget result) ++ javaToString (jget (this).nAME)))
        jset result (((jget result) ++ javaToString (jget (this).name)))
        jset result (((jget result) ++ javaToString "\" "))
        forM_ [0 .. attributeSize - 1] $ \i -> javaIteration (pure ()) $ do
            key <- jpure ((javaCast (jindex attributeKeys (i)) :: String))
            value <- jpure ((javaCast (jio (HashMap.get ((jget this.base.otherAttributes)) key)) :: String))
            when ((value /= javaNull) && ((Prelude.fromEnum (Prelude.compare value (jget (stringUtil).eMPTY_STRING)) - 1) /= 0)) $ do
                jset result (((jget result) ++ javaToString key))
                jset result (((jget result) ++ javaToString "=\""))
                jset result (((jget result) ++ javaToString value))
                jset result (((jget result) ++ javaToString "\" "))
        jset result (((jget result) ++ javaToString (jget (this).eND)))
        jset result (((jget result) ++ javaToString (jget (this).eNDINPUT)))
        jset result (((jget result) ++ javaToString (jget (this).after)))
        jpure ((jget result))


