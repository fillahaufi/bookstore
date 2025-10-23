module ApplicationHelper
  def nav_link_classes(active: false)
    base = "flex items-center gap-3 rounded-md px-3 py-2 transition"
    active ? "#{base} bg-slate-800 text-white" : "#{base} text-slate-200 hover:bg-slate-800/60 hover:text-white"
  end
end
