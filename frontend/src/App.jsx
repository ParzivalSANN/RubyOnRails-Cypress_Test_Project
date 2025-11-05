import { Routes, Route } from "react-router-dom";
import Posts from "./pages/Posts";

export default function App() {
  return (
    <Routes>
      <Route path="/" element={<Posts />} />
    </Routes>
  );
}