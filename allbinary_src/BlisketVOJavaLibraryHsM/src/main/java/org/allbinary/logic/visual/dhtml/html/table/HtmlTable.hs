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
-- package org.allbinary.logic.visual.dhtml.html.table
module HtmlTable (module HtmlTable, module HtmlTag) where

import HtmlTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, addRow, addRow_super, addRow_impl, toString, toString_super, toString_impl, eND, sTART, eNDTAG, cLASS, dIRECTION, iD, lANG, uNITS, bORDER, cELLPADDING, cELLSPACING, cOLS, fLOAT, fRAME, rULES, sTYLE, bORDERCOLLAPSE, numberOfColumns, before, border, cellpadding, cellspacing, style, name, after, htmlRowsVector)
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
import qualified HtmlRow -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified HashMap -- same package or java.lang
import qualified Set -- same package or java.lang
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified HtmlTag -- org.allbinary.logic.visual.dhtml.html.HtmlTag
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings

default (Int, Int64, Double)

data HtmlTable = HtmlTable
    { header_ :: JavaHeader
    , base :: HtmlTag.HtmlTag
    , eND :: IORef (String)
    , sTART :: IORef (String)
    , eNDTAG :: IORef (String)
    , cLASS :: IORef (String)
    , dIRECTION :: IORef (String)
    , iD :: IORef (String)
    , lANG :: IORef (String)
    , uNITS :: IORef (String)
    , bORDER :: IORef (String)
    , cELLPADDING :: IORef (String)
    , cELLSPACING :: IORef (String)
    , cOLS :: IORef (String)
    , fLOAT :: IORef (String)
    , fRAME :: IORef (String)
    , rULES :: IORef (String)
    , sTYLE :: IORef (String)
    , bORDERCOLLAPSE :: IORef (String)
    , numberOfColumns :: IORef (Int)
    , before :: IORef (String)
    , border :: IORef (String)
    , cellpadding :: IORef (String)
    , cellspacing :: IORef (String)
    , style :: IORef (String)
    , name :: IORef (String)
    , after :: IORef (String)
    , htmlRowsVector :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull HtmlTable where
    javaNull = javaNullRecord "HtmlTable"

instance JavaEquals HtmlTable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HtmlTable where
    (==) = jrecordEquals

instance JavaObjectClass HtmlTable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.dhtml.html.table.HtmlTable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HtmlTag.HtmlTag) a => JavaFieldOf.JFieldOf n HtmlTable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eND" HtmlTable a where
    jfieldOf object = object.eND

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTART" HtmlTable a where
    jfieldOf object = object.sTART

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eNDTAG" HtmlTable a where
    jfieldOf object = object.eNDTAG

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cLASS" HtmlTable a where
    jfieldOf object = object.cLASS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dIRECTION" HtmlTable a where
    jfieldOf object = object.dIRECTION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iD" HtmlTable a where
    jfieldOf object = object.iD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lANG" HtmlTable a where
    jfieldOf object = object.lANG

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uNITS" HtmlTable a where
    jfieldOf object = object.uNITS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bORDER" HtmlTable a where
    jfieldOf object = object.bORDER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cELLPADDING" HtmlTable a where
    jfieldOf object = object.cELLPADDING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cELLSPACING" HtmlTable a where
    jfieldOf object = object.cELLSPACING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOLS" HtmlTable a where
    jfieldOf object = object.cOLS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fLOAT" HtmlTable a where
    jfieldOf object = object.fLOAT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fRAME" HtmlTable a where
    jfieldOf object = object.fRAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rULES" HtmlTable a where
    jfieldOf object = object.rULES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTYLE" HtmlTable a where
    jfieldOf object = object.sTYLE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bORDERCOLLAPSE" HtmlTable a where
    jfieldOf object = object.bORDERCOLLAPSE

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "numberOfColumns" HtmlTable a where
    jfieldOf object = object.numberOfColumns

instance (a ~ (String)) => JavaFieldOf.JFieldOf "before" HtmlTable a where
    jfieldOf object = object.before

instance (a ~ (String)) => JavaFieldOf.JFieldOf "border" HtmlTable a where
    jfieldOf object = object.border

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cellpadding" HtmlTable a where
    jfieldOf object = object.cellpadding

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cellspacing" HtmlTable a where
    jfieldOf object = object.cellspacing

instance (a ~ (String)) => JavaFieldOf.JFieldOf "style" HtmlTable a where
    jfieldOf object = object.style

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" HtmlTable a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "after" HtmlTable a where
    jfieldOf object = object.after

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "htmlRowsVector" HtmlTable a where
    jfieldOf object = object.htmlRowsVector

newRecord_ :: IO HtmlTable
newRecord_ = do
    base <- HtmlTag.newRecord_
    let header_ = base.header_
    eND <- newIORef ""
    sTART <- newIORef ""
    eNDTAG <- newIORef ""
    cLASS <- newIORef ""
    dIRECTION <- newIORef ""
    iD <- newIORef ""
    lANG <- newIORef ""
    uNITS <- newIORef ""
    bORDER <- newIORef ""
    cELLPADDING <- newIORef ""
    cELLSPACING <- newIORef ""
    cOLS <- newIORef ""
    fLOAT <- newIORef ""
    fRAME <- newIORef ""
    rULES <- newIORef ""
    sTYLE <- newIORef ""
    bORDERCOLLAPSE <- newIORef ""
    numberOfColumns <- newIORef 0
    before <- newIORef ""
    border <- newIORef ""
    cellpadding <- newIORef ""
    cellspacing <- newIORef ""
    style <- newIORef ""
    name <- newIORef ""
    after <- newIORef ""
    htmlRowsVector <- newIORef javaNull
    let this = HtmlTable header_ base eND sTART eNDTAG cLASS dIRECTION iD lANG uNITS bORDER cELLPADDING cELLSPACING cOLS fLOAT fRAME rULES sTYLE bORDERCOLLAPSE numberOfColumns before border cellpadding cellspacing style name after htmlRowsVector
    jregisterLevel header_ this
    jregisterMethod header_ "addRow" (\() -> addRow_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: HtmlTable -> IO ()
initFields_ this = do
    jset this.eND (">")
    jset this.sTART ("<table ")
    jset this.eNDTAG ("</table>")
    jset this.cLASS ("class")
    jset this.dIRECTION ("dir")
    jset this.iD ("id")
    jset this.lANG ("lang")
    jset this.uNITS ("units")
    jset this.bORDER ("border")
    jset this.cELLPADDING ("cellpadding")
    jset this.cELLSPACING ("cellspacing")
    jset this.cOLS ("cols")
    jset this.fLOAT ("float")
    jset this.fRAME ("frame")
    jset this.rULES ("rules")
    jset this.sTYLE ("style")
    jset this.bORDERCOLLAPSE ("border-collapse: collapse")
    jset this.numberOfColumns (0)
    pure ()

new_4 :: String -> String -> String -> String -> IO HtmlTable
new_4 before cellpadding cellspacing after = do
    this <- newRecord_
    init_4 this before cellpadding cellspacing after
    pure this

init_4 :: HtmlTable -> String -> String -> String -> String -> IO ()
init_4 this before cellpadding cellspacing after = do
        HtmlTag.init_ this.base
        initFields_ this
        jset (this).before (before)
        jset (this).cellpadding (cellpadding)
        jset (this).cellspacing (cellspacing)
        jset (this).after (after)
        assignedValue <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        jset (this).htmlRowsVector (assignedValue)
        Control.Monad.void (HtmlTag.addAttribute this (jget (this).bORDER) (jget ((jio (CommonPhoneStrings.getInstance))).zERO))
        Control.Monad.void (HtmlTag.addAttribute this (jget (this).cELLPADDING) (jget (this).cellpadding))
        Control.Monad.void (HtmlTag.addAttribute this (jget (this).cELLSPACING) (jget (this).cellspacing))
        Control.Monad.void (HtmlTag.addAttribute this (jget (this).sTYLE) (jget (this).bORDERCOLLAPSE))
        pure ()


addRow :: (JavaObjectClass this_) => this_ -> HtmlRow.HtmlRow -> IO (())
addRow object_ a1 = jmethod object_ "addRow" (\() -> (addRow_impl (javaCast object_ :: HtmlTable))) () a1

addRow_super :: (JavaObjectClass this_) => this_ -> HtmlRow.HtmlRow -> IO (())
addRow_super object_ a1 = (addRow_impl (javaCast object_ :: HtmlTable)) a1

addRow_impl :: HtmlTable -> HtmlRow.HtmlRow -> IO (())
addRow_impl this htmlRow = do
        when ((jget (this).numberOfColumns) < (jio (HtmlRow.getNumberOfColumns htmlRow))) $ do
            assignedValue <- (HtmlRow.getNumberOfColumns htmlRow)
            jset (this).numberOfColumns (assignedValue)
        Control.Monad.void (BasicArrayList.add ((jget (this).htmlRowsVector)) htmlRow)
        pure ()


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: HtmlTable))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: HtmlTable))

toString_impl :: HtmlTable -> IO (String)
toString_impl this = do
        stringUtil <- (StringUtil.getInstance)
        result <- newIORef =<< jpure ((jget (stringUtil).eMPTY_STRING))
        attributeKeys <- (Set.toArray ((jio (HashMap.keySet ((jget (this).base.otherAttributes))))))
        jset result ((jget (this).before))
        jset result (((jget result) ++ javaToString (jget (this).sTART)))
        jset result (((jget result) ++ javaToString " "))
        forM_ [0 .. (jlength attributeKeys) - 1] $ \i -> javaIteration (pure ()) $ do
            key <- jpure ((javaCast (jindex attributeKeys (i)) :: String))
            value <- jpure ((javaCast (jio (HashMap.get ((jget this.base.otherAttributes)) key)) :: String))
            when ((value /= javaNull) && ((Prelude.fromEnum (Prelude.compare value (jget (stringUtil).eMPTY_STRING)) - 1) /= 0)) $ do
                jset result (((jget result) ++ javaToString key))
                jset result (((jget result) ++ javaToString "=\""))
                jset result (((jget result) ++ javaToString value))
                jset result (((jget result) ++ javaToString "\" "))
        jset result (((jget result) ++ javaToString (jget (this).eND)))
        size <- (BasicArrayList.size ((jget (this).htmlRowsVector)))
        forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
            assignedValue <- (Any.toString ((jio (BasicArrayList.get ((jget (this).htmlRowsVector)) i))))
            jset result (((jget result) ++ javaToString assignedValue))
            jset result (((jget result) ++ javaToString " "))
        jset result (((jget result) ++ javaToString (jget (this).eNDTAG)))
        jset result (((jget result) ++ javaToString (jget (this).after)))
        jpure ((jget result))


