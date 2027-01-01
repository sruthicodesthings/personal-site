import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = {title:"Sruthi Suresh :)",description:"Books, music, films and everything else."};
export default function RootLayout({children}:{children:React.ReactNode}){return <html lang="en"><body>{children}</body></html>}
